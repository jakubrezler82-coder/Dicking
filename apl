<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dicking - Neuro-Aesthetic Well-being</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body, html { margin: 0; padding: 0; width: 100%; height: 100%; overflow: hidden; background: #000; font-family: 'Inter', sans-serif; color: #fff; }
        canvas { display: block; position: fixed; inset: 0; z-index: 1; }
        
        /* Ekrany */
        .screen { 
            position: fixed; 
            inset: 0; 
            z-index: 50; 
            display: flex; 
            flex-direction: column; 
            align-items: center; 
            justify-content: center; 
            padding: 1rem; 
            transition: opacity 1s ease, visibility 1s; 
            background: rgba(0,0,0,0.85); 
        }
        
        .hidden { opacity: 0; visibility: hidden; pointer-events: none; }
        
        /* Szkło */
        .glass { 
            background: rgba(15, 15, 15, 0.90); 
            backdrop-filter: blur(20px); 
            border: 1px solid rgba(255, 255, 255, 0.08); 
            border-radius: 2rem; 
            width: 100%; 
            max-width: 550px; 
            position: relative; 
            max-height: 85vh; 
            overflow-y: auto; 
            scrollbar-width: none; 
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            margin-top: 2rem; 
        }
        .glass::-webkit-scrollbar { display: none; }

        .btn-primary { background: #fff; color: #000; font-weight: 800; padding: 1rem 2rem; border-radius: 9999px; text-transform: uppercase; letter-spacing: 0.1em; transition: all 0.3s; cursor: pointer; font-size: 0.9rem; margin-top: 1rem; display: inline-block; }
        .btn-primary:hover { background: #8b5cf6; color: #fff; transform: scale(1.05); }
        .btn-loading { opacity: 0.7; pointer-events: none; position: relative; }
        .btn-loading::after { content: '...'; animation: ellipsis 1.5s infinite; }
        
        .survey-option { border: 1px solid rgba(255,255,255,0.1); padding: 0.75rem; border-radius: 0.75rem; cursor: pointer; transition: all 0.2s; text-align: center; font-size: 0.9rem; }
        .survey-option:hover { background: rgba(139, 92, 246, 0.2); border-color: #8b5cf6; }
        .survey-option.selected { background: #8b5cf6; border-color: #a78bfa; color: white; }
        
        #progress-bar-container { width: 100%; height: 4px; background: rgba(255,255,255,0.1); border-radius: 2px; margin-top: 20px; overflow: hidden; }
        #progress-bar-fill { width: 0%; height: 100%; background: #8b5cf6; transition: width 1s linear; }
        
        @keyframes ellipsis { 0% { content: '.'; } 33% { content: '..'; } 66% { content: '...'; } }

        /* Lang Switcher */
        .lang-switch { 
            position: fixed; 
            top: 1.5rem; 
            right: 1.5rem; 
            z-index: 60; 
            display: flex; 
            gap: 0.5rem; 
            flex-wrap: wrap; 
            justify-content: flex-end; 
            max-width: 90vw;
            transition: opacity 0.8s ease, transform 0.8s ease; 
        }
        .lang-switch.fade-out {
            opacity: 0;
            pointer-events: none;
            transform: translateY(-20px);
        }

        .lang-btn { font-size: 0.7rem; font-weight: bold; opacity: 0.5; cursor: pointer; transition: opacity 0.3s; padding: 4px 6px; }
        .lang-btn.active { opacity: 1; text-decoration: underline; text-underline-offset: 4px; color: #8b5cf6; }
        .lang-btn:hover { opacity: 1; }
        .divider { opacity: 0.3; font-size: 0.7rem; display: flex; align-items: center; }

        /* Typography */
        h1 { font-size: 2.5rem; line-height: 1.1; }
        h2 { font-size: 1.25rem; }
        p { font-size: 0.85rem; }
        
        @media (min-width: 640px) {
            h1 { font-size: 3.5rem; }
            h2 { font-size: 1.5rem; }
            p { font-size: 1rem; }
            .glass { padding: 3rem; }
        }
    </style>
</head>
<body onclick="initAudioContext()"> 

    <canvas id="hypnoCanvas"></canvas>

    <!-- Language Switcher -->
    <div id="lang-switcher" class="lang-switch glass" style="padding: 0.4rem 0.8rem; border-radius: 1rem; border: 1px solid rgba(255,255,255,0.1); background: rgba(0,0,0,0.6); margin-top: 0; box-shadow: none;">
        <span class="lang-btn active" onclick="setLang('pl')" id="lang-pl">PL</span><span class="divider">|</span>
        <span class="lang-btn" onclick="setLang('en')" id="lang-en">EN</span><span class="divider">|</span>
        <span class="lang-btn" onclick="setLang('de')" id="lang-de">DE</span><span class="divider">|</span>
        <span class="lang-btn" onclick="setLang('fr')" id="lang-fr">FR</span><span class="divider">|</span>
        <span class="lang-btn" onclick="setLang('es')" id="lang-es">ES</span>
    </div>

    <!-- 1. EKRAN POWITALNY -->
    <div id="screen-welcome" class="screen">
        <div class="glass p-6 sm:p-10 text-center shadow-2xl border border-purple-500/20">
            <h1 class="font-black italic uppercase tracking-widest mb-4">Dicking</h1>
            <h2 data-key="welcome_sub" class="font-bold text-purple-400 mb-4 text-left leading-tight">Twoja chwila na dobrostan psychiczny</h2>
            <div class="text-gray-400 text-left space-y-3 leading-relaxed mb-6">
                <p data-key="welcome_p1">W świecie permanentnego przebodźcowania, Twoja kora przedczołowa pracuje w trybie awaryjnym. Relaksacja to nie luksus – to imperatyw biologiczny.</p>
                <p data-key="welcome_p2">Opierając się na badaniach nad <strong>reakcją relaksacyjną</strong>, ta sesja wykorzystuje fiksację wzrokową oraz dudnienia binauralne Theta.</p>
                <p data-key="welcome_p3" class="italic text-xs text-gray-500 mt-2">Pozwól algorytmom zadbać o Twoją neurochemię.</p>
            </div>
            <button data-key="btn_start" onclick="nextScreen('welcome', 'pre-survey')" class="btn-primary">Rozpocznij proces</button>
        </div>
    </div>

    <!-- 2. ANKIETA PRZED -->
    <div id="screen-pre-survey" class="screen hidden">
        <div class="glass p-6 sm:p-10 text-center shadow-2xl">
            <h2 data-key="pre_title" class="font-bold mb-6">Status układu nerwowego?</h2>
            <div class="grid grid-cols-2 gap-3 mb-6">
                <div data-key="pre_opt_1" class="survey-option" onclick="selectOption(this, 'pre')">Krytyczny stres</div>
                <div data-key="pre_opt_2" class="survey-option" onclick="selectOption(this, 'pre')">Wyczerpanie</div>
                <div data-key="pre_opt_3" class="survey-option" onclick="selectOption(this, 'pre')">Neutralny</div>
                <div data-key="pre_opt_4" class="survey-option" onclick="selectOption(this, 'pre')">Spokój</div>
                <div data-key="pre_opt_5" class="survey-option" onclick="selectOption(this, 'pre')">Głęboki Relaks</div>
                <div data-key="pre_opt_6" class="survey-option" onclick="selectOption(this, 'pre')">Błogostan</div>
            </div>
            <p data-key="pre_note" class="text-xs text-gray-500 mb-6 italic uppercase tracking-widest"></p>
            <button id="btn-pre-next" data-key="btn_generate" onclick="handlePreSurveyNext()" class="btn-primary">✨ Generuj Sesję</button>
        </div>
    </div>

    <!-- 3. INSTRUKCJA / SESJA -->
    <div id="screen-instructions" class="screen hidden">
        <div class="glass p-8 sm:p-12 text-center shadow-2xl border border-purple-500/30 relative overflow-hidden">
            <!-- AI Content -->
            <div id="ai-intention-container" class="mb-6 p-4 bg-purple-900/20 rounded-xl border border-purple-500/20 animate-pulse transition-all duration-500">
                <h3 data-key="ai_intention_label" class="text-[10px] uppercase tracking-[0.2em] text-purple-300 mb-2">Twoja Intencja Neuro-Estetyczna</h3>
                <p id="ai-intention-text" class="text-lg font-serif italic text-white leading-tight">...</p>
            </div>

            <h2 id="ins-main" data-key="ins_init" class="text-2xl font-light uppercase tracking-tighter mb-2">Inicjacja...</h2>
            <p id="ins-sub" class="text-purple-400 text-xs uppercase tracking-[0.3em] font-bold mb-4">...</p>
            
            <div id="progress-bar-container"><div id="progress-bar-fill"></div></div>
            
            <div data-key="ins_footer" class="mt-6 text-[10px] text-gray-500 uppercase tracking-widest">
                Skup wzrok na pulsującym punkcie. Podążaj za ruchem.
            </div>
        </div>
    </div>

    <!-- 4. EKRAN PO SESJI -->
    <div id="screen-post-survey" class="screen hidden">
        <div class="glass p-6 sm:p-10 text-center shadow-2xl">
            <h2 data-key="post_title" class="text-2xl font-bold mb-2">Sesja zakończona</h2>
            <p data-key="post_sub" class="text-sm text-purple-400 mb-6 italic">Kora wzrokowa V5 wraca do normy...</p>
            <h3 data-key="post_q" class="text-lg font-semibold mb-4">Status po rekalibracji?</h3>
            <div class="grid grid-cols-2 gap-3 mb-6">
                <div data-key="post_opt_1" class="survey-option" onclick="selectOption(this, 'post')">Głęboki spokój</div>
                <div data-key="post_opt_2" class="survey-option" onclick="selectOption(this, 'post')">Wyraźna ulga</div>
                <div data-key="post_opt_3" class="survey-option" onclick="selectOption(this, 'post')">Lekkie rozluźnienie</div>
                <div data-key="post_opt_4" class="survey-option" onclick="selectOption(this, 'post')">Bez zmian</div>
            </div>
            <textarea id="feedback" class="w-full bg-white/5 border border-white/10 rounded-xl p-3 text-sm mb-4 focus:border-purple-500 outline-none h-20 text-gray-300 resize-none"></textarea>
            <button id="btn-post-next" data-key="btn_analyze" onclick="handlePostSurveyNext()" class="btn-primary">✨ Analizuj Wynik</button>
        </div>
    </div>

    <!-- 5. PODSUMOWANIE -->
    <div id="screen-summary" class="screen hidden">
        <div class="glass p-6 sm:p-12 text-center shadow-2xl max-w-2xl">
            <h2 class="text-3xl font-black italic mb-2">Psychogram</h2>
            <p data-key="sum_sub" class="text-purple-400 text-xs uppercase tracking-widest mb-6">Raport Końcowy AI ✨</p>
            
            <div class="space-y-4 text-left">
                <div class="bg-white/5 p-4 rounded-2xl border border-white/10">
                    <h3 data-key="sum_delta" class="text-xs font-bold text-purple-300 mb-1 uppercase">∆ Delta Zmiany</h3>
                    <p id="summary-analysis" class="text-sm text-gray-300 leading-relaxed italic">...</p>
                </div>

                <div class="bg-gradient-to-br from-purple-900/40 to-black p-4 rounded-2xl border border-purple-500/20">
                    <h3 data-key="sum_imp" class="text-xs font-bold text-purple-300 mb-1 uppercase">Imperatyw Biologiczny</h3>
                    <p id="summary-advice" class="text-base font-serif text-white leading-relaxed">...</p>
                </div>
            </div>

            <button data-key="btn_end" onclick="location.reload()" class="btn-primary mt-6">Zakończ i wróć</button>
        </div>
    </div>

    <!-- Panel Sterowania Sesją -->
    <div id="session-controls" class="fixed bottom-10 left-1/2 -translate-x-1/2 z-[60] opacity-0 pointer-events-none transition-opacity duration-1000 w-full text-center px-4">
        <button id="btn-stop-session" onclick="finishSession()" class="bg-black/50 hover:bg-black border border-white/20 px-8 py-3 rounded-full text-[10px] uppercase tracking-widest font-bold backdrop-blur-md text-white transition-all shadow-lg">Zakończ Sesję</button>
    </div>

    <script>
        // --- CONSTANTS & CONFIG ---
        const apiKey = "AIzaSyBOAGpmI_fogjkugpZYKX81TJMVP2URnJg"; // API Key injection
        const canvas = document.getElementById('hypnoCanvas');
        const ctx = canvas.getContext('2d');
        let active = false, isIntro = false, time = 0, swing = 0;
        let audioCtx, nodes = [];
        let preValue = '', postValue = '';
        let preIndex = 2; // Default Neutral
        let currentLang = 'pl'; // Default language

        // --- TRANSLATIONS ---
        const translations = {
            pl: {
                welcome_sub: "Twoja chwila na dobrostan psychiczny",
                welcome_p1: "W świecie permanentnego przebodźcowania, Twoja kora przedczołowa pracuje w trybie awaryjnym. Relaksacja to imperatyw biologiczny.",
                welcome_p2: "Opierając się na badaniach nad <strong>reakcją relaksacyjną</strong>, ta sesja wykorzystuje fiksację wzrokową oraz fale Theta.",
                welcome_p3: "Pozwól algorytmom zadbać o Twoją neurochemię.",
                btn_start: "Rozpocznij proces",
                pre_title: "Jak się czujesz ?",
                pre_opt_1: "Zestresowany",
                pre_opt_2: "Wyczerpany",
                pre_opt_3: "Neutralnie",
                pre_opt_4: "Spokojnie",
                pre_opt_5: "Zrelaksowany",
                pre_opt_6: "Błogo",
                pre_note: "",
                btn_generate: "✨ Generuj Sesję",
                ai_intention_label: "Twoja Intencja Neuro-Estetyczna",
                ins_init: "Inicjacja...",
                ins_footer: "Skup wzrok na pulsującym punkcie. Podążaj za ruchem.",
                ins_calib: "Kalibrowanie synaps...",
                post_title: "Sesja zakończona",
                post_sub: "Kora wzrokowa V5 wraca do normy...",
                post_q: "Status po rekalibracji?",
                post_opt_1: "Głęboki spokój",
                post_opt_2: "Wyraźna ulga",
                post_opt_3: "Lekkie rozluźnienie",
                post_opt_4: "Bez zmian",
                feedback_placeholder: "Zanotuj myśli lub wizje (opcjonalne)...",
                btn_analyze: "✨ Analizuj Wynik",
                sum_sub: "Raport Końcowy AI ✨",
                sum_delta: "∆ Delta Zmiany",
                sum_imp: "Imperatyw Biologiczny",
                sum_process: "Przetwarzanie danych...",
                sum_gen: "Generowanie recepty...",
                btn_end: "Zakończ i wróć",
                btn_loading_pre: "Kalibrowanie neuronów...",
                btn_loading_post: "Analiza synaptyczna...",
                alert_select: "Proszę wybrać opcję.",
                btn_stop: "Zakończ Sesję",
                fallback_intention: "Twoja podświadomość jest gotowa na reset.",
                fallback_analysis: "Delta zmiany wskazuje na udaną rekalibrację układu limbicznego.",
                fallback_advice: "Pij wodę i unikaj gwałtownych ruchów egzystencjalnych.",
                mantras: ["Oddech płynie...", "Myśli zwalniają...", "Ciało ciąży...", "Umysł cichnie..."],
                phases: ["Faza 1: Inicjacja", "Faza 2: Fiksacja", "Faza 3: Synchronizacja", "Faza 4: Głęboki Trans"]
            },
            en: {
                welcome_sub: "Your moment for mental well-being",
                welcome_p1: "In a world of permanent overstimulation, your prefrontal cortex operates in emergency mode. Relaxation is a biological imperative.",
                welcome_p2: "Based on <strong>relaxation response</strong> research, this session uses visual fixation and Theta binaural beats.",
                welcome_p3: "Let algorithms take care of your neurochemistry.",
                btn_start: "Start Process",
                pre_title: "Nervous System Status?",
                pre_opt_1: "Critical Stress",
                pre_opt_2: "Exhaustion",
                pre_opt_3: "Neutral",
                pre_opt_4: "Calm",
                pre_opt_5: "Deep Relaxation",
                pre_opt_6: "Bliss",
                pre_note: "AI will adjust session parameters.",
                btn_generate: "✨ Generate Session",
                ai_intention_label: "Your Neuro-Aesthetic Intention",
                ins_init: "Initiation...",
                ins_footer: "Focus on the pulsating point. Follow the movement.",
                ins_calib: "Calibrating synapses...",
                post_title: "Session Complete",
                post_sub: "Visual cortex V5 returning to baseline...",
                post_q: "Status post-recalibration?",
                post_opt_1: "Deep Calm",
                post_opt_2: "Clear Relief",
                post_opt_3: "Slight Relaxation",
                post_opt_4: "No Change",
                feedback_placeholder: "Note thoughts or visions (optional)...",
                btn_analyze: "✨ Analyze Result",
                sum_sub: "AI Final Report ✨",
                sum_delta: "∆ Change Delta",
                sum_imp: "Biological Imperative",
                sum_process: "Processing data...",
                sum_gen: "Generating prescription...",
                btn_end: "Finish & Return",
                btn_loading_pre: "Calibrating neurons...",
                btn_loading_post: "Synaptic analysis...",
                alert_select: "Please select an option.",
                btn_stop: "End Session",
                fallback_intention: "Your subconscious is ready for a reset.",
                fallback_analysis: "Change delta indicates successful limbic recalibration.",
                fallback_advice: "Drink water and avoid sudden existential movements.",
                mantras: ["Breath flows...", "Thoughts slow...", "Body heavy...", "Mind quiet..."],
                phases: ["Phase 1: Initiation", "Phase 2: Fixation", "Phase 3: Synchronization", "Phase 4: Deep Trance"]
            },
            de: {
                welcome_sub: "Dein Moment für psychisches Wohlbefinden",
                welcome_p1: "In einer Welt ständiger Reizüberflutung arbeitet dein präfrontaler Cortex im Notfallmodus. Entspannung ist ein biologischer Imperativ.",
                welcome_p2: "Basierend auf der Forschung zur <strong>Entspannungsreaktion</strong> nutzt diese Sitzung visuelle Fixierung und Theta-Beats.",
                welcome_p3: "Lass Algorithmen sich um deine Neurochemie kümmern.",
                btn_start: "Prozess Starten",
                pre_title: "Status des Nervensystems?",
                pre_opt_1: "Kritischer Stress",
                pre_opt_2: "Erschöpfung",
                pre_opt_3: "Neutral",
                pre_opt_4: "Ruhig",
                pre_opt_5: "Tiefe Entspannung",
                pre_opt_6: "Glückseligkeit",
                pre_note: "KI passt die Sitzungsparameter an.",
                btn_generate: "✨ Sitzung Generieren",
                ai_intention_label: "Deine Neuro-Ästhetische Intention",
                ins_init: "Initiierung...",
                ins_footer: "Fokussiere den pulsierenden Punkt. Folge der Bewegung.",
                ins_calib: "Kalibrierung der Synapsen...",
                post_title: "Sitzung Beendet",
                post_sub: "Visueller Cortex V5 kehrt zur Basislinie zurück...",
                post_q: "Status nach der Rekalibrierung?",
                post_opt_1: "Tiefe Ruhe",
                post_opt_2: "Deutliche Erleichterung",
                post_opt_3: "Leichte Entspannung",
                post_opt_4: "Keine Änderung",
                feedback_placeholder: "Notiere Gedanken oder Visionen (optional)...",
                btn_analyze: "✨ Ergebnis Analysieren",
                sum_sub: "KI Abschlussbericht ✨",
                sum_delta: "∆ Veränderungs-Delta",
                sum_imp: "Biologischer Imperativ",
                sum_process: "Daten werden verarbeitet...",
                sum_gen: "Rezept wird generiert...",
                btn_end: "Beenden & Zurück",
                btn_loading_pre: "Kalibrierung der Neuronen...",
                btn_loading_post: "Synaptische Analyse...",
                alert_select: "Bitte wähle eine Option.",
                btn_stop: "Sitzung Beenden",
                fallback_intention: "Dein Unterbewusstsein ist bereit für einen Reset.",
                fallback_analysis: "Das Veränderungs-Delta zeigt eine erfolgreiche limbische Rekalibrierung.",
                fallback_advice: "Trink Wasser und vermeide plötzliche existenzielle Bewegungen.",
                mantras: ["Atem fließt...", "Gedanken langsam...", "Körper schwer...", "Geist still..."],
                phases: ["Phase 1: Initiierung", "Phase 2: Fixierung", "Phase 3: Synchronisation", "Phase 4: Tiefe Trance"]
            },
            fr: {
                welcome_sub: "Votre moment de bien-être mental",
                welcome_p1: "Dans un monde de surstimulation permanente, votre cortex préfrontal fonctionne en mode d'urgence. La relaxation est un impératif biologique.",
                welcome_p2: "Basée sur la recherche sur la <strong>réponse de relaxation</strong>, cette session utilise la fixation visuelle et les ondes Thêta.",
                welcome_p3: "Laissez les algorithmes prendre soin de votre neurochimie.",
                btn_start: "Démarrer le Processus",
                pre_title: "État du système nerveux ?",
                pre_opt_1: "Stress Critique",
                pre_opt_2: "Épuisement",
                pre_opt_3: "Neutre",
                pre_opt_4: "Calme",
                pre_opt_5: "Relaxation Profonde",
                pre_opt_6: "Félicité",
                pre_note: "L'IA ajustera les paramètres de la session.",
                btn_generate: "✨ Générer la Session",
                ai_intention_label: "Votre Intention Neuro-Esthétique",
                ins_init: "Initiation...",
                ins_footer: "Fixez le point pulsant. Suivez le mouvement.",
                ins_calib: "Calibrage des synapses...",
                post_title: "Session Terminée",
                post_sub: "Le cortex visuel V5 revient à la normale...",
                post_q: "Statut après recalibrage ?",
                post_opt_1: "Calme Profond",
                post_opt_2: "Soulagement Clair",
                post_opt_3: "Légère Détente",
                post_opt_4: "Aucun Changement",
                feedback_placeholder: "Notez vos pensées ou visions (optionnel)...",
                btn_analyze: "✨ Analyser le Résultat",
                sum_sub: "Rapport Final IA ✨",
                sum_delta: "∆ Delta de Changement",
                sum_imp: "Impératif Biologique",
                sum_process: "Traitement des données...",
                sum_gen: "Génération de la prescription...",
                btn_end: "Terminer & Retour",
                btn_loading_pre: "Calibrage des neurones...",
                btn_loading_post: "Analyse synaptique...",
                alert_select: "Veuillez sélectionner une option.",
                btn_stop: "Terminer la Session",
                fallback_intention: "Votre subconscient est prêt pour une réinitialisation.",
                fallback_analysis: "Le delta de changement indique une recalibration limbique réussie.",
                fallback_advice: "Buvez de l'eau et évitez les mouvements existentiels brusques.",
                mantras: ["Le souffle coule...", "Pensées lentes...", "Corps lourd...", "Esprit calme..."],
                phases: ["Phase 1 : Initiation", "Phase 2 : Fixation", "Phase 3 : Synchronisation", "Phase 4 : Transe Profonde"]
            },
            es: {
                welcome_sub: "Tu momento de bienestar mental",
                welcome_p1: "En un mundo de sobreestimulación permanente, tu corteza prefrontal opera en modo de emergencia. La relajación es un imperativo biológico.",
                welcome_p2: "Basado en la investigación de la <strong>respuesta de relajación</strong>, esta sesión utiliza fijación visual y ondas Theta.",
                welcome_p3: "Deja que los algoritmos cuiden de tu neuroquímica.",
                btn_start: "Iniciar Proceso",
                pre_title: "¿Estado del sistema nervioso?",
                pre_opt_1: "Estrés Crítico",
                pre_opt_2: "Agotamiento",
                pre_opt_3: "Neutral",
                pre_opt_4: "Calma",
                pre_opt_5: "Relajación Profunda",
                pre_opt_6: "Beatitud",
                pre_note: "La IA ajustará los parámetros de la sesión.",
                btn_generate: "✨ Generar Sesión",
                ai_intention_label: "Tu Intención Neuroestética",
                ins_init: "Iniciación...",
                ins_footer: "Enfoca el punto pulsante. Sigue el movimiento.",
                ins_calib: "Calibrando sinapsis...",
                post_title: "Sesión Completada",
                post_sub: "Corteza visual V5 volviendo a la base...",
                post_q: "¿Estado post-recalibración?",
                post_opt_1: "Calma Profunda",
                post_opt_2: "Alivio Claro",
                post_opt_3: "Relajación Leve",
                post_opt_4: "Sin Cambios",
                feedback_placeholder: "Anota pensamientos o visiones (opcional)...",
                btn_analyze: "✨ Analizar Resultado",
                sum_sub: "Informe Final IA ✨",
                sum_delta: "∆ Delta de Cambio",
                sum_imp: "Imperativo Biológico",
                sum_process: "Procesando datos...",
                sum_gen: "Generando prescripción...",
                btn_end: "Terminar y Volver",
                btn_loading_pre: "Calibrando neuronas...",
                btn_loading_post: "Análisis sináptico...",
                alert_select: "Por favor selecciona una opción.",
                btn_stop: "Terminar Sesión",
                fallback_intention: "Tu subconsciente está listo para un reinicio.",
                fallback_analysis: "El delta de cambio indica una recalibración límbica exitosa.",
                fallback_advice: "Bebe agua y evita movimientos existenciales bruscos.",
                mantras: ["Aliento fluye...", "Pensamientos lentos...", "Cuerpo pesado...", "Mente quieta..."],
                phases: ["Fase 1: Iniciación", "Fase 2: Fijación", "Fase 3: Sincronización", "Fase 4: Trance Profundo"]
            }
        };

        const langMap = {
            'pl': 'Polish',
            'en': 'English',
            'de': 'German',
            'fr': 'French',
            'es': 'Spanish'
        };

        let sessionMantras = [...translations[currentLang].mantras];

        // --- LANGUAGE LOGIC ---
        function setLang(lang) {
            currentLang = lang;
            document.querySelectorAll('.lang-btn').forEach(btn => btn.classList.remove('active'));
            document.getElementById('lang-' + lang).classList.add('active');
            updateInterface();
        }

        function updateInterface() {
            const t = translations[currentLang];
            document.querySelectorAll('[data-key]').forEach(el => {
                const key = el.getAttribute('data-key');
                if (t[key] !== undefined) el.innerHTML = t[key];
            });
            document.getElementById('feedback').placeholder = t.feedback_placeholder;
            document.getElementById('btn-stop-session').innerText = t.btn_stop;
            // Reset mantras if not in session
            if (!active) sessionMantras = [...t.mantras];
            
            // If showing loading texts
            document.getElementById('ai-intention-text').innerText = isIntro ? document.getElementById('ai-intention-text').innerText : t.ins_calib;
            document.getElementById('summary-analysis').innerText = t.sum_process;
            document.getElementById('summary-advice').innerText = t.sum_gen;
        }

        // Initialize Lang
        updateInterface();

        function resize() {
            canvas.width = window.innerWidth;
            canvas.height = window.innerHeight;
        }
        window.addEventListener('resize', resize);
        resize();

        // --- RENDERER (Visuals) ---
        function drawSpiral(cx, cy) {
            const bands = 45, maxR = Math.max(canvas.width, canvas.height) * 1.5;
            ctx.save();
            ctx.translate(cx, cy);
            ctx.rotate(time * 0.25);
            for (let i = bands; i > 0; i--) {
                const r = (i * (maxR / bands) + (time * 120)) % maxR;
                ctx.beginPath(); ctx.arc(0, 0, Math.abs(r), 0, Math.PI * 2);
                ctx.strokeStyle = i % 2 === 0 ? "#fff" : "#000";
                ctx.lineWidth = (maxR / bands) * 0.9; ctx.stroke();
            }
            ctx.restore();
            time += active ? 0.03 : 0.005;
        }

        function drawAnatomy(cx, cy) {
            // Skalowanie dynamiczne
            const baseSize = 400;
            const targetSize = Math.min(canvas.height * 0.45, canvas.width * 0.6);
            const scale = targetSize / baseSize;

            const len = 320; 
            const amp = Math.PI / 4;
            const angle = Math.sin(swing) * amp;
            if (active && !isIntro) swing += 0.04;

            ctx.save();
            ctx.translate(cx, cy);
            ctx.scale(scale, scale);

            const drawPart = (ox, oy) => {
                const g = ctx.createRadialGradient(ox, oy, 0, ox, oy, 70);
                g.addColorStop(0, "#fce4d6"); g.addColorStop(0.4, "#d08b74"); g.addColorStop(0.9, "#8d5543"); g.addColorStop(1, "#000");
                ctx.fillStyle = g; ctx.beginPath(); ctx.arc(ox, oy, 62, 0, Math.PI * 2); ctx.fill();
            };
            drawPart(-55, 20); drawPart(55, 20);

            ctx.rotate(angle);
            const shaftG = ctx.createLinearGradient(-45, 0, 45, 0);
            shaftG.addColorStop(0, "#8d5543"); shaftG.addColorStop(0.3, "#d08b74"); shaftG.addColorStop(0.5, "#fce4d6"); shaftG.addColorStop(0.7, "#d08b74"); shaftG.addColorStop(1, "#8d5543");
            ctx.fillStyle = shaftG; ctx.beginPath(); ctx.roundRect(-42, -len, 84, len, [35, 35, 0, 0]); ctx.fill();

            ctx.beginPath(); ctx.moveTo(-15, -60); ctx.bezierCurveTo(-35, -140, 25, -200, 10, -280);
            ctx.strokeStyle = "rgba(100, 50, 180, 0.15)"; ctx.lineWidth = 3; ctx.stroke();

            const glansG = ctx.createRadialGradient(0, -len - 15, 8, 0, -len - 15, 75);
            glansG.addColorStop(0, "#e894a4"); glansG.addColorStop(0.5, "#c46a80"); glansG.addColorStop(1, "#3b1622");
            ctx.fillStyle = glansG; ctx.beginPath(); ctx.ellipse(0, -len - 10, 60, 72, 0, 0, Math.PI * 2); ctx.fill();

            if (active && !isIntro) {
                const p = (Math.sin(time * 15) + 1) * 4;
                ctx.beginPath(); ctx.arc(0, -len - 40, 6 + p, 0, Math.PI * 2);
                ctx.fillStyle = "#fff"; ctx.shadowBlur = 40; ctx.shadowColor = "#a78bfa"; ctx.fill();
            }
            ctx.restore();
        }

        function loop() {
            const cx = canvas.width / 2, cy = canvas.height / 2;
            ctx.fillStyle = "#000"; ctx.fillRect(0, 0, canvas.width, canvas.height);
            drawSpiral(cx, cy);
            const v = ctx.createRadialGradient(cx, cy, 0, cx, cy, Math.max(cx, cy));
            v.addColorStop(0, "rgba(0,0,0,0)"); v.addColorStop(1, "rgba(0,0,0,0.95)");
            ctx.fillStyle = v; ctx.fillRect(0, 0, canvas.width, canvas.height);
            drawAnatomy(cx, canvas.height * 0.75); 
            requestAnimationFrame(loop);
        }
        loop();

        // --- AUDIO ---
        function initAudioContext() {
            if (!audioCtx) audioCtx = new (window.AudioContext || window.webkitAudioContext)();
            if (audioCtx.state === 'suspended') audioCtx.resume();
        }

        async function setupAudio(play) {
            initAudioContext(); 
            if (play) {
                // Konfiguracja częstotliwości w zależności od preIndex
                // 0: Krytyczny Stres -> Głębokie uziemienie (Baza ~60Hz, Binaural 4Hz Delta/Theta)
                // 1: Wyczerpanie -> Regeneracja (Baza 174Hz Solfeggio, Binaural 5Hz Theta)
                // 2: Neutralny -> Kreatywność (Baza 110Hz, Binaural 6Hz Theta - Domyślne)
                // 3: Spokój -> Wgląd (Baza 256Hz C, Binaural 7.83Hz Schumann)
                // 4: Głęboki Relaks -> Healing (Baza 432Hz, Binaural 8Hz Alpha)
                // 5: Błogostan -> DNA Repair / Love (Baza 528Hz, Binaural 7.83Hz Schumann)
                
                const configs = [
                    { f1: 60, f2: 64, sub: 30 },      // 0: Stress
                    { f1: 174, f2: 179, sub: 87 },    // 1: Exhaustion
                    { f1: 110, f2: 116, sub: 55 },    // 2: Neutral (Default)
                    { f1: 256, f2: 263.83, sub: 128 },// 3: Calm
                    { f1: 432, f2: 440, sub: 216 },   // 4: Deep Relaxation
                    { f1: 528, f2: 535.83, sub: 264 } // 5: Bliss (New)
                ];
                
                // Wybór konfiguracji
                const c = configs[preIndex] || configs[2];

                const master = audioCtx.createGain(); master.connect(audioCtx.destination);
                master.gain.setValueAtTime(0, audioCtx.currentTime); master.gain.linearRampToValueAtTime(0.25, audioCtx.currentTime + 5);
                const osc = (f, p, v) => {
                    const o = audioCtx.createOscillator(); const pn = audioCtx.createPanner(); const g = audioCtx.createGain();
                    pn.setPosition(p, 0, 0); o.frequency.value = f; g.gain.value = v;
                    o.connect(pn); pn.connect(g); g.connect(master); o.start(); nodes.push(o, g);
                };
                
                // Zastosowanie dynamicznych częstotliwości
                osc(c.f1, -1, 0.8); // Lewy
                osc(c.f2, 1, 0.8);  // Prawy (różnica tworzy dudnienie)
                osc(c.sub, 0, 0.6); // Sub-bass (środek)
                
                nodes.push(master);
            } else {
                nodes.forEach(n => n.stop ? n.stop() : (n.gain ? n.gain.linearRampToValueAtTime(0, audioCtx.currentTime + 1) : null));
                nodes = [];
            }
        }

        // --- FLOW & UI HELPERS ---
        function nextScreen(current, next) {
            if (current === 'welcome') initAudioContext();

            document.getElementById('screen-' + current).classList.add('hidden');
            document.getElementById('screen-' + next).classList.remove('hidden');
            if (next === 'instructions') runSessionFlow();
        }

        function selectOption(el, type) {
            const container = el.parentElement;
            // Capture index before modifying classes
            const children = [...container.children];
            
            children.forEach(c => c.classList.remove('selected'));
            el.classList.add('selected');
            
            if (type === 'pre') {
                preValue = el.innerText;
                // Zapisz indeks wybranej opcji dla konfiguracji audio (0-5)
                preIndex = children.indexOf(el);
            }
            else postValue = el.innerText;
        }

        // --- FEATURE 1: PRE-SESSION AI GENERATION ---
        async function handlePreSurveyNext() {
            const t = translations[currentLang];
            const targetLangName = langMap[currentLang];

            if (!preValue) return alert(t.alert_select);
            
            const btn = document.getElementById('btn-pre-next');
            const originalText = btn.innerText;
            btn.innerText = t.btn_loading_pre;
            btn.classList.add('btn-loading');

            try {
                const prompt = `
                Role: Surreal wellbeing app assistant "Dicking".
                User language: ${targetLangName}.
                User status: "${preValue}". 
                Task: Generate a JSON object (no markdown) containing:
                1. "intention": Short, soothing, neuro-aesthetic intention for this session (in ${targetLangName}, max 10 words).
                2. "mantras": Array of 4 very short hypnotic phrases (in ${targetLangName}, max 3 words each) related to release and anatomy.
                Return ONLY raw JSON.
                `;

                const response = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=${apiKey}`, {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify({ 
                        contents: [{ parts: [{ text: prompt }] }],
                        generationConfig: { responseMimeType: "application/json" }
                    })
                });

                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }
                
                const data = await response.json();
                
                let text = data.candidates?.[0]?.content?.parts?.[0]?.text || '{}';
                // Usuń znaczniki markdown, które powodują błąd parsowania
                text = text.replace(/```json|```/g, '').trim();

                const result = JSON.parse(text);
                
                document.getElementById('ai-intention-text').innerText = result.intention;
                if(result.mantras && result.mantras.length >= 4) {
                    sessionMantras = result.mantras;
                }

            } catch (e) {
                console.warn("AI Offline or Error:", e);
                document.getElementById('ai-intention-text').innerText = t.fallback_intention;
                sessionMantras = [...t.mantras];
            }

            btn.innerText = originalText;
            btn.classList.remove('btn-loading');
            nextScreen('pre-survey', 'instructions');
        }

        async function runSessionFlow() {
            isIntro = true;
            active = true;
            
            // HIDE LANG SWITCHER
            document.getElementById('lang-switcher').classList.add('fade-out');

            setupAudio(true);
            const fill = document.getElementById('progress-bar-fill');
            const mainT = document.getElementById('ins-main');
            const subT = document.getElementById('ins-sub');
            const t = translations[currentLang];
            
            const steps = [
                { m: sessionMantras[0], s: t.phases[0] },
                { m: sessionMantras[1], s: t.phases[1] },
                { m: sessionMantras[2], s: t.phases[2] },
                { m: sessionMantras[3], s: t.phases[3] }
            ];

            let p = 0;
            const interval = setInterval(() => {
                p += (1/30) * 100; fill.style.width = p + '%';
                const idx = Math.floor((p/100) * steps.length);
                if (steps[idx]) { mainT.innerText = steps[idx].m; subT.innerText = steps[idx].s; }
                if (p >= 100) { 
                    clearInterval(interval); 
                    document.getElementById('screen-instructions').classList.add('hidden');
                    isIntro = false;
                    document.getElementById('session-controls').style.opacity = '1';
                    document.getElementById('session-controls').style.pointerEvents = 'auto';
                }
            }, 1000);
        }

        function finishSession() {
            active = false;
            
            // SHOW LANG SWITCHER
            document.getElementById('lang-switcher').classList.remove('fade-out');

            setupAudio(false);
            document.getElementById('session-controls').style.opacity = '0';
            document.getElementById('session-controls').style.pointerEvents = 'none';
            document.getElementById('screen-post-survey').classList.remove('hidden');
        }

        // --- FEATURE 2: POST-SESSION AI ANALYSIS ---
        async function handlePostSurveyNext() {
            const t = translations[currentLang];
            const targetLangName = langMap[currentLang];

            if (!postValue) return alert(t.alert_select);

            const btn = document.getElementById('btn-post-next');
            const originalText = btn.innerText;
            btn.innerText = t.btn_loading_post;
            btn.classList.add('btn-loading');
            
            const feedback = document.getElementById('feedback').value;

            try {
                const prompt = `
                Role: Neurobiologist-surrealist scientist.
                User language: ${targetLangName}.
                Data: User finished "Dicking" hypnosis.
                State Before: "${preValue}". State After: "${postValue}". Notes: "${feedback}".
                Task: Generate JSON object (no markdown) containing:
                1. "analysis": Scientific-sounding (neurobiology), but slightly surreal analysis of user state shift (in ${targetLangName}, max 25 words).
                2. "advice": "Biological Imperative" - specific, weird but potentially helpful micro-advice for the day (in ${targetLangName}, max 20 words).
                Return ONLY raw JSON.
                `;

                const response = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=${apiKey}`, {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify({ 
                        contents: [{ parts: [{ text: prompt }] }],
                        generationConfig: { responseMimeType: "application/json" }
                    })
                });

                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }

                const data = await response.json();
                
                let text = data.candidates?.[0]?.content?.parts?.[0]?.text || '{}';
                // Usuń znaczniki markdown, które powodują błąd parsowania
                text = text.replace(/```json|```/g, '').trim();

                const result = JSON.parse(text);

                document.getElementById('summary-analysis').innerText = result.analysis;
                document.getElementById('summary-advice').innerText = result.advice;

            } catch (e) {
                console.warn("AI Offline or Error:", e);
                document.getElementById('summary-analysis').innerText = t.fallback_analysis;
                document.getElementById('summary-advice').innerText = t.fallback_advice;
            }

            btn.innerText = originalText;
            btn.classList.remove('btn-loading');
            nextScreen('post-survey', 'summary');
        }
    </script>
</body>
</html>
