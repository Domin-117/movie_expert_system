import json
import os
import sys
import tkinter as tk
from tkinter import ttk, messagebox

import clips
from clips import Symbol


def get_app_dir() -> str:
    if getattr(sys, "frozen", False):
        return os.path.dirname(sys.executable)
    return os.path.dirname(os.path.abspath(__file__))


class ExpertSystemGUI:
    """Warstwa GUI: nie zawiera żadnych danych przedmiotowych ani treści
    pytań. Pytania, opcje i tytuły filmów pochodzą z resources.json,
    a wiedza i wnioskowanie z knowledge_base.clp."""

    def __init__(self, root: tk.Tk):
        self.root = root
        self.base_dir = get_app_dir()
        self.env = clips.Environment()
        self.resources: dict = {}

        self.selected_single = tk.StringVar()
        self.selected_multi: dict[str, tk.BooleanVar] = {}
        self.current_question_fact = None
        self.current_q_type = "single"

        self.root.minsize(680, 420)
        self._build_ui()
        self.restart()

    #zasoby
    def _ui(self, key: str, default: str = "") -> str:
        return self.resources.get("ui", {}).get(key, default)

    def _load_external_files(self):
        res_path = os.path.join(self.base_dir, "resources.json")
        clp_path = os.path.join(self.base_dir, "knowledge_base.clp")

        with open(res_path, "r", encoding="utf-8") as f:
            self.resources = json.load(f)

        self.root.title(self._ui("title"))
        self.submit_btn.config(text=self._ui("submit_button"))
        self.restart_btn.config(text=self._ui("restart_button"))

        self.env.clear()
        self.env.load(clp_path)

    #budowa interfejsu
    def _build_ui(self):
        self.main_frame = ttk.Frame(self.root, padding=24)
        self.main_frame.pack(fill=tk.BOTH, expand=True)

        self.question_label = ttk.Label(
            self.main_frame, text="", font=("Segoe UI", 13, "bold"),
            wraplength=620, justify=tk.CENTER,
        )
        self.question_label.pack(pady=(10, 20))

        self.options_frame = ttk.Frame(self.main_frame)
        self.options_frame.pack(pady=10)

        self.buttons_frame = ttk.Frame(self.main_frame)
        self.buttons_frame.pack(side=tk.BOTTOM, pady=15)

        self.submit_btn = ttk.Button(self.buttons_frame, command=self.submit_answer)
        self.submit_btn.pack(side=tk.LEFT, padx=8)
        self.restart_btn = ttk.Button(self.buttons_frame, command=self.restart)
        self.restart_btn.pack(side=tk.LEFT, padx=8)

    def restart(self):
        try:
            self._load_external_files()
        except Exception as e:
            messagebox.showerror(self._ui("error_title", "Error"), str(e))
            return
        self.env.reset()
        self.env.run()
        self._update_view()

    def _clear_options(self):
        for widget in self.options_frame.winfo_children():
            widget.destroy()
        self.selected_single.set("")
        self.selected_multi.clear()

    #odczyt stanu CLIPS
    def _find_question(self):
        for fact in self.env.facts():
            if fact.template.name == "current-question":
                return fact
        return None

    def _find_recommendations(self) -> list[str]:
        return [str(f["movie"]) for f in self.env.facts()
                if f.template.name == "recommendation"]

    #widok
    def _update_view(self):
        self._clear_options()
        self.current_question_fact = self._find_question()

        if self.current_question_fact is None:
            self._show_results()
            return

        fact = self.current_question_fact
        attr_key = str(fact["attribute"])
        self.current_q_type = str(fact["type"])
        options = [str(opt) for opt in fact["options"]]
        all_labels = self.resources.get("options", {})
        labels = {**all_labels.get("_common", {}), **all_labels.get(attr_key, {})}

        self.question_label.config(
            text=self.resources.get("questions", {}).get(attr_key, attr_key))
        self.submit_btn.config(state=tk.NORMAL)

        columns = 2 if len(options) > 4 else 1
        for i, opt in enumerate(options):
            label = labels.get(opt, opt)
            if self.current_q_type == "multi":
                var = tk.BooleanVar(value=False)
                self.selected_multi[opt] = var
                widget = ttk.Checkbutton(self.options_frame, text=label, variable=var)
            else:
                widget = ttk.Radiobutton(self.options_frame, text=label, value=opt,
                                         variable=self.selected_single)
            widget.grid(row=i // columns, column=i % columns,
                        sticky=tk.W, padx=24, pady=3)

    def _show_results(self):
        movies = self._find_recommendations()
        titles = [self.resources.get("movies", {}).get(m, m) for m in movies]
        key = "result_prefix" if len(titles) == 1 else "result_prefix_many"
        prefix = self._ui(key)
        self.question_label.config(text=prefix + "\n\n" + "\n".join(titles))
        self.submit_btn.config(state=tk.DISABLED)

    #odpowiedź
    def submit_answer(self):
        if self.current_question_fact is None:
            return

        attr_key = str(self.current_question_fact["attribute"])

        if self.current_q_type == "multi":
            values = [opt for opt, var in self.selected_multi.items() if var.get()]
            warning = self._ui("select_many")
        else:
            choice = self.selected_single.get()
            values = [choice] if choice else []
            warning = self._ui("select_one")

        if not values:
            messagebox.showwarning(self._ui("selection_title"), warning)
            return

        self.current_question_fact.retract()
        template = self.env.find_template("preference")
        for val in values:
            # Symbole pozostają symbolami (bez przekształceń formy danych)
            template.assert_fact(attribute=Symbol(attr_key), value=Symbol(val))

        self.env.run()
        self._update_view()


if __name__ == "__main__":
    root = tk.Tk()
    app = ExpertSystemGUI(root)
    root.mainloop()