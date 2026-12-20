; Odpowiedzi uzytkownika
(deftemplate preference
    (slot attribute (type SYMBOL))
    (slot value (type SYMBOL)))

; Fakt protokolu CLIPS -> GUI (przekazuje aktualne pytanie do interfejsu, nie jest faktem sterujacym)
(deftemplate current-question
    (slot attribute (type SYMBOL))
    (slot type (type SYMBOL) (default single))
    (multislot options (type SYMBOL)))

; Wynik wnioskowania
(deftemplate recommendation
    (slot movie (type SYMBOL)))

; Reguly pytajace

(defrule ask-genre
    (not (preference (attribute genre)))
    (not (current-question))
    =>
    (assert (current-question (attribute genre) (type multi)
        (options action documentary horror comedy adventure crime romance thriller))))

; action
(defrule ask-seen-terminator
    (preference (attribute genre) (value action))
    (not (preference (attribute seen_terminator)))
    (not (current-question))
    =>
    (assert (current-question (attribute seen_terminator) (options yes no))))

(defrule ask-war-movie
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (not (preference (attribute war_movie)))
    (not (current-question))
    =>
    (assert (current-question (attribute war_movie) (options yes no))))

(defrule ask-western
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (not (preference (attribute western)))
    (not (current-question))
    =>
    (assert (current-question (attribute western) (options yes no))))

(defrule ask-western-style
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value yes))
    (not (preference (attribute western_style)))
    (not (current-question))
    =>
    (assert (current-question (attribute western_style) (options old fresh))))

(defrule ask-serious-action
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value no))
    (not (preference (attribute serious_action)))
    (not (current-question))
    =>
    (assert (current-question (attribute serious_action) (options yes no))))

(defrule ask-action-era
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value no))
    (preference (attribute serious_action) (value yes))
    (not (preference (attribute action_era)))
    (not (current-question))
    =>
    (assert (current-question (attribute action_era) (options now future))))

; documentary
(defrule ask-doc-topic
    (preference (attribute genre) (value documentary))
    (not (preference (attribute doc_topic)))
    (not (current-question))
    =>
    (assert (current-question (attribute doc_topic) (type multi) (options snowboard rock street religion woody_allen other))))

(defrule ask-pain-or-paint
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value street))
    (not (preference (attribute pain_or_paint)))
    (not (current-question))
    =>
    (assert (current-question (attribute pain_or_paint) (options pain paint))))

; wspolny atrybut subtitles dla documentary i thriller
(defrule ask-subtitles
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value other))
    (not (preference (attribute subtitles)))
    (not (current-question))
    =>
    (assert (current-question (attribute subtitles) (options bothers fine))))

; horror
(defrule ask-horror-style
    (preference (attribute genre) (value horror))
    (not (preference (attribute horror_style)))
    (not (current-question))
    =>
    (assert (current-question (attribute horror_style) (options chainsaw classic_new asylums other))))

; comedy
(defrule ask-drama-with-laughter
    (preference (attribute genre) (value comedy))
    (not (preference (attribute drama_with_laughter)))
    (not (current-question))
    =>
    (assert (current-question (attribute drama_with_laughter) (options yes no))))

(defrule ask-singing
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value no))
    (not (preference (attribute singing)))
    (not (current-question))
    =>
    (assert (current-question (attribute singing) (options yes no))))

(defrule ask-wordplay
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value no))
    (preference (attribute singing) (value no))
    (not (preference (attribute wordplay)))
    (not (current-question))
    =>
    (assert (current-question (attribute wordplay) (options yes no))))

(defrule ask-adverse-bw
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (not (preference (attribute adverse_bw)))
    (not (current-question))
    =>
    (assert (current-question (attribute adverse_bw) (options yes no))))

(defrule ask-paul-newman
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (not (preference (attribute paul_newman)))
    (not (current-question))
    =>
    (assert (current-question (attribute paul_newman) (options yes no))))

(defrule ask-great-or-legend
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value yes))
    (not (preference (attribute great_or_legend)))
    (not (current-question))
    =>
    (assert (current-question (attribute great_or_legend) (options great legend))))

(defrule ask-gritty-or-pretty
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value no))
    (not (preference (attribute gritty_or_pretty)))
    (not (current-question))
    =>
    (assert (current-question (attribute gritty_or_pretty) (options pretty gritty))))

(defrule ask-quirky-indie
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value no))
    (preference (attribute gritty_or_pretty) (value pretty))
    (not (preference (attribute quirky_indie)))
    (not (current-question))
    =>
    (assert (current-question (attribute quirky_indie) (options yes no))))

(defrule ask-lewd-humor
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value no))
    (not (preference (attribute lewd_humor)))
    (not (current-question))
    =>
    (assert (current-question (attribute lewd_humor) (options more less))))

; adventure
(defrule ask-firefly-fan
    (preference (attribute genre) (value adventure))
    (not (preference (attribute firefly_fan)))
    (not (current-question))
    =>
    (assert (current-question (attribute firefly_fan) (options yes no))))

(defrule ask-kids-leads
    (preference (attribute genre) (value adventure))
    (preference (attribute firefly_fan) (value no))
    (not (preference (attribute kids_leads)))
    (not (current-question))
    =>
    (assert (current-question (attribute kids_leads) (options yes no))))

(defrule ask-thrills-adventure
    (preference (attribute genre) (value adventure))
    (preference (attribute firefly_fan) (value no))
    (preference (attribute kids_leads) (value yes))
    (not (preference (attribute thrills_adventure)))
    (not (current-question))
    =>
    (assert (current-question (attribute thrills_adventure) (options yes no))))

; crime
(defrule ask-diatribes
    (preference (attribute genre) (value crime))
    (not (preference (attribute diatribes)))
    (not (current-question))
    =>
    (assert (current-question (attribute diatribes) (options yes no))))

(defrule ask-upset-drugs
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (not (preference (attribute upset_drugs)))
    (not (current-question))
    =>
    (assert (current-question (attribute upset_drugs) (options yes no))))

(defrule ask-mob-story
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (preference (attribute upset_drugs) (value yes))
    (not (preference (attribute mob_story)))
    (not (current-question))
    =>
    (assert (current-question (attribute mob_story) (options yes no))))

(defrule ask-hip-hop
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (preference (attribute upset_drugs) (value no))
    (not (preference (attribute hip_hop)))
    (not (current-question))
    =>
    (assert (current-question (attribute hip_hop) (options yes no))))

; romance
(defrule ask-cruise-or-damon
    (preference (attribute genre) (value romance))
    (not (preference (attribute cruise_or_damon)))
    (not (current-question))
    =>
    (assert (current-question (attribute cruise_or_damon) (options tom matt))))

; thriller
(defrule ask-brutal-scene
    (preference (attribute genre) (value thriller))
    (not (preference (attribute brutal_scene)))
    (not (current-question))
    =>
    (assert (current-question (attribute brutal_scene) (options yes no))))

(defrule ask-seen-dragon-tattoo
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value no))
    (not (preference (attribute seen_dragon_tattoo)))
    (not (current-question))
    =>
    (assert (current-question (attribute seen_dragon_tattoo) (options yes no))))

(defrule ask-seen-played-with-fire
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value no))
    (preference (attribute seen_dragon_tattoo) (value yes))
    (not (preference (attribute seen_played_with_fire)))
    (not (current-question))
    =>
    (assert (current-question (attribute seen_played_with_fire) (options yes no))))

(defrule ask-completely-confused
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (not (preference (attribute completely_confused)))
    (not (current-question))
    =>
    (assert (current-question (attribute completely_confused) (options yes no))))

(defrule ask-subtitles-2
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (preference (attribute completely_confused) (value no))
    (not (preference (attribute subtitles)))
    (not (current-question))
    =>
    (assert (current-question (attribute subtitles) (options bothers fine))))

(defrule ask-keep-mellow
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (preference (attribute completely_confused) (value no))
    (preference (attribute subtitles) (value bothers))
    (not (preference (attribute keep_mellow)))
    (not (current-question))
    =>
    (assert (current-question (attribute keep_mellow) (options yes no))))


; Reguly rekomendacji

(defrule rec-terminator-2
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value yes))
    =>
    (assert (recommendation (movie terminator_2))))

(defrule rec-black-hawk-down
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value yes))
    =>
    (assert (recommendation (movie black_hawk_down))))

(defrule rec-once-upon-a-time-in-the-west
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value yes))
    (preference (attribute western_style) (value old))
    =>
    (assert (recommendation (movie once_upon_a_time_in_the_west))))

(defrule rec-true-grit
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value yes))
    (preference (attribute western_style) (value fresh))
    =>
    (assert (recommendation (movie true_grit))))

(defrule rec-top-gun
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value no))
    (preference (attribute serious_action) (value no))
    =>
    (assert (recommendation (movie top_gun))))

(defrule rec-shooter
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value no))
    (preference (attribute serious_action) (value yes))
    (preference (attribute action_era) (value now))
    =>
    (assert (recommendation (movie shooter))))

(defrule rec-aeon-flux
    (preference (attribute genre) (value action))
    (preference (attribute seen_terminator) (value no))
    (preference (attribute war_movie) (value no))
    (preference (attribute western) (value no))
    (preference (attribute serious_action) (value yes))
    (preference (attribute action_era) (value future))
    =>
    (assert (recommendation (movie aeon_flux))))

(defrule rec-art-of-flight
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value snowboard))
    =>
    (assert (recommendation (movie art_of_flight))))

(defrule rec-year-of-the-horse
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value rock))
    =>
    (assert (recommendation (movie year_of_the_horse))))

(defrule rec-bones-brigade
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value street))
    (preference (attribute pain_or_paint) (value pain))
    =>
    (assert (recommendation (movie bones_brigade))))

(defrule rec-exit-through-the-gift-shop
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value street))
    (preference (attribute pain_or_paint) (value paint))
    =>
    (assert (recommendation (movie exit_through_the_gift_shop))))

(defrule rec-religulous
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value religion))
    =>
    (assert (recommendation (movie religulous))))

(defrule rec-woody-allen-doc
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value woody_allen))
    =>
    (assert (recommendation (movie woody_allen_doc))))

(defrule rec-grizzly-man
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value other))
    (preference (attribute subtitles) (value bothers))
    =>
    (assert (recommendation (movie grizzly_man))))

(defrule rec-man-on-wire
    (preference (attribute genre) (value documentary))
    (preference (attribute doc_topic) (value other))
    (preference (attribute subtitles) (value fine))
    =>
    (assert (recommendation (movie man_on_wire))))

(defrule rec-the-evil-dead
    (preference (attribute genre) (value horror))
    (preference (attribute horror_style) (value chainsaw))
    =>
    (assert (recommendation (movie the_evil_dead))))

(defrule rec-cabin-in-the-woods
    (preference (attribute genre) (value horror))
    (preference (attribute horror_style) (value classic_new))
    =>
    (assert (recommendation (movie cabin_in_the_woods))))

(defrule rec-session-9
    (preference (attribute genre) (value horror))
    (preference (attribute horror_style) (value asylums))
    =>
    (assert (recommendation (movie session_9))))

(defrule rec-insidious
    (preference (attribute genre) (value horror))
    (preference (attribute horror_style) (value other))
    =>
    (assert (recommendation (movie insidious))))

(defrule rec-happy-gilmore
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value no))
    (preference (attribute singing) (value yes))
    =>
    (assert (recommendation (movie happy_gilmore))))

(defrule rec-duck-soup
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value no))
    (preference (attribute singing) (value no))
    (preference (attribute wordplay) (value yes))
    =>
    (assert (recommendation (movie duck_soup))))

(defrule rec-ferris-bueller
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value no))
    (preference (attribute singing) (value no))
    (preference (attribute wordplay) (value no))
    =>
    (assert (recommendation (movie ferris_bueller))))

(defrule rec-slap-shot
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value yes))
    (preference (attribute great_or_legend) (value great))
    =>
    (assert (recommendation (movie slap_shot))))

(defrule rec-butch-cassidy
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value yes))
    (preference (attribute great_or_legend) (value legend))
    =>
    (assert (recommendation (movie butch_cassidy))))

(defrule rec-trainspotting
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value no))
    (preference (attribute gritty_or_pretty) (value gritty))
    =>
    (assert (recommendation (movie trainspotting))))

(defrule rec-lost-in-translation
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value no))
    (preference (attribute gritty_or_pretty) (value pretty))
    (preference (attribute quirky_indie) (value yes))
    =>
    (assert (recommendation (movie lost_in_translation))))

(defrule rec-big-fish
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value yes))
    (preference (attribute paul_newman) (value no))
    (preference (attribute gritty_or_pretty) (value pretty))
    (preference (attribute quirky_indie) (value no))
    =>
    (assert (recommendation (movie big_fish))))

(defrule rec-clerks
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value no))
    (preference (attribute lewd_humor) (value more))
    =>
    (assert (recommendation (movie clerks))))

(defrule rec-manhattan
    (preference (attribute genre) (value comedy))
    (preference (attribute drama_with_laughter) (value yes))
    (preference (attribute adverse_bw) (value no))
    (preference (attribute lewd_humor) (value less))
    =>
    (assert (recommendation (movie manhattan))))

(defrule rec-serenity
    (preference (attribute genre) (value adventure))
    (preference (attribute firefly_fan) (value yes))
    =>
    (assert (recommendation (movie serenity))))

(defrule rec-star-trek-2
    (preference (attribute genre) (value adventure))
    (preference (attribute firefly_fan) (value no))
    (preference (attribute kids_leads) (value no))
    =>
    (assert (recommendation (movie star_trek_2))))

(defrule rec-super-8
    (preference (attribute genre) (value adventure))
    (preference (attribute firefly_fan) (value no))
    (preference (attribute kids_leads) (value yes))
    (preference (attribute thrills_adventure) (value yes))
    =>
    (assert (recommendation (movie super_8))))

(defrule rec-hunger-games
    (preference (attribute genre) (value adventure))
    (preference (attribute firefly_fan) (value no))
    (preference (attribute kids_leads) (value yes))
    (preference (attribute thrills_adventure) (value no))
    =>
    (assert (recommendation (movie hunger_games))))

(defrule rec-reservoir-dogs
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value yes))
    =>
    (assert (recommendation (movie reservoir_dogs))))

(defrule rec-millers-crossing
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (preference (attribute upset_drugs) (value yes))
    (preference (attribute mob_story) (value yes))
    =>
    (assert (recommendation (movie millers_crossing))))

(defrule rec-clay-pigeons
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (preference (attribute upset_drugs) (value yes))
    (preference (attribute mob_story) (value no))
    =>
    (assert (recommendation (movie clay_pigeons))))

(defrule rec-hustle-and-flow
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (preference (attribute upset_drugs) (value no))
    (preference (attribute hip_hop) (value yes))
    =>
    (assert (recommendation (movie hustle_and_flow))))

(defrule rec-traffic
    (preference (attribute genre) (value crime))
    (preference (attribute diatribes) (value no))
    (preference (attribute upset_drugs) (value no))
    (preference (attribute hip_hop) (value no))
    =>
    (assert (recommendation (movie traffic))))

(defrule rec-vanilla-sky
    (preference (attribute genre) (value romance))
    (preference (attribute cruise_or_damon) (value tom))
    =>
    (assert (recommendation (movie vanilla_sky))))

(defrule rec-good-will-hunting
    (preference (attribute genre) (value romance))
    (preference (attribute cruise_or_damon) (value matt))
    =>
    (assert (recommendation (movie good_will_hunting))))

(defrule rec-girl-with-dragon-tattoo
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value no))
    (preference (attribute seen_dragon_tattoo) (value no))
    =>
    (assert (recommendation (movie girl_with_dragon_tattoo))))

(defrule rec-girl-who-played-with-fire
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value no))
    (preference (attribute seen_dragon_tattoo) (value yes))
    (preference (attribute seen_played_with_fire) (value no))
    =>
    (assert (recommendation (movie girl_who_played_with_fire))))

(defrule rec-girl-who-kicked-hornets-nest
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value no))
    (preference (attribute seen_dragon_tattoo) (value yes))
    (preference (attribute seen_played_with_fire) (value yes))
    =>
    (assert (recommendation (movie girl_who_kicked_hornets_nest))))

(defrule rec-pi
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (preference (attribute completely_confused) (value yes))
    =>
    (assert (recommendation (movie pi))))

(defrule rec-tomboy
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (preference (attribute completely_confused) (value no))
    (preference (attribute subtitles) (value fine))
    =>
    (assert (recommendation (movie tomboy))))

(defrule rec-midnight-cowboy
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (preference (attribute completely_confused) (value no))
    (preference (attribute subtitles) (value bothers))
    (preference (attribute keep_mellow) (value yes))
    =>
    (assert (recommendation (movie midnight_cowboy))))

(defrule rec-the-machinist
    (preference (attribute genre) (value thriller))
    (preference (attribute brutal_scene) (value yes))
    (preference (attribute completely_confused) (value no))
    (preference (attribute subtitles) (value bothers))
    (preference (attribute keep_mellow) (value no))
    =>
    (assert (recommendation (movie the_machinist))))