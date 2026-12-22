-- TweakData Browser 2.0
-- Split-view browser with saved-tweak manager, revert-to-default and breadcrumb navigation.

-- Detect the selected PAYDAY 2 language using Diesel Idstring keys.
-- Keep these locale IDs in sync with the embedded translation dictionaries below.
local TDB_LANGUAGE = "english"
local TDB_ENGINE_LANGUAGE_KEY = nil

local function tdb_detect_language()
    if not SystemInfo or not SystemInfo.language or not Idstring then
        return "english"
    end

    local current_language_key
    local language_ok = pcall(function()
        current_language_key = SystemInfo:language():key()
        TDB_ENGINE_LANGUAGE_KEY = current_language_key
    end)
    if not language_ok or current_language_key == nil then
        return "english"
    end

    -- Compare the engine language Idstring directly, as used by PAYDAY 2.
    if current_language_key == Idstring("german"):key() then return "de" end
    if current_language_key == Idstring("french"):key() then return "fr" end
    if current_language_key == Idstring("italian"):key() then return "it" end
    if current_language_key == Idstring("spanish"):key() then return "es" end
    if current_language_key == Idstring("dutch"):key() then return "nl" end
    if current_language_key == Idstring("russian"):key() then return "ru" end
    if current_language_key == Idstring("japanese"):key() then return "ja" end
    if current_language_key == Idstring("schinese"):key() then return "schinese" end
    if current_language_key == Idstring("latam"):key() then return "latam" end
    if current_language_key == Idstring("korean"):key() then return "ko" end
    if current_language_key == Idstring("polish"):key() then return "pl" end
    if current_language_key == Idstring("portuguese"):key() then return "pt" end

    -- English and unsupported engine languages use the built-in English strings.
    if current_language_key == Idstring("english"):key() then return "english" end
    return "english"
end

TDB_LANGUAGE = tdb_detect_language()

-- Localizations are embedded in this file instead of loaded with dofile().
-- This avoids ModPath / working-directory / file extraction issues in older BLT builds.
local TDB_LOCALE_DATA = {
    ["de"] = {
        ["TWEAKDATA BROWSER 2.0"] = "TWEAKDATA-BROWSER 2.0",
        ["Search all tweak_data..."] = "Gesamte tweak_data durchsuchen...",
        ["Filter this table..."] = "Diese Tabelle filtern...",
        ["Type the selected value here..."] = "Ausgewählten Wert hier eingeben...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "HOCH / RUNTER  VORSCHAU    ENTER  ÖFFNEN / BEARBEITEN    LINKS / RECHTS  SEITE    ESC  ABBRECHEN / ZURÜCK",
        ["ROOT"] = "WURZEL",
        ["UP"] = "HOCH",
        ["CHANGED TWEAKDATA LIST"] = "GEÄNDERTE TWEAKDATA",
        ["BACK [ESC]"] = "ZURÜCK [ESC]",
        ["PREV"] = "ZURÜCK",
        ["NEXT"] = "WEITER",
        ["Search saved tweaks..."] = "Gespeicherte Tweaks suchen...",
        ["Auto-save enabled"] = "Automatisches Speichern aktiviert",
        ["Save failed"] = "Speichern fehlgeschlagen",
        ["Saved"] = "Gespeichert",
        ["Type not saveable"] = "Dieser Typ kann nicht gespeichert werden",
        ["Enter a valid number"] = "Gib eine gültige Zahl ein",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Tabellen werden durchsucht und nicht durch eine leere Tabelle ersetzt. Wähle zum Umwandeln einen anderen Typ.",
        ["Cannot save: original value type cannot be restored safely"] = "Speichern nicht möglich: Der ursprüngliche Werttyp kann nicht sicher wiederhergestellt werden",
        ["This value cannot be serialized safely"] = "Dieser Wert kann nicht sicher serialisiert werden",
        ["Value matches default; override removed"] = "Wert entspricht dem Standard; Überschreibung entfernt",
        ["WARNING: VALUE TYPE CHANGE"] = "WARNUNG: ÄNDERUNG DES WERTTYPS",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "%s in %s ändern?\nDies kann Spiellogik, Menüs oder gespeicherte Daten beschädigen.\nDas Spiel könnte abstürzen. Fahre nur fort, wenn du das Risiko akzeptierst.",
        ["CONTINUE"] = "FORTFAHREN",
        ["CANCEL"] = "ABBRECHEN",
        ["Tweak path no longer exists"] = "Tweak-Pfad existiert nicht mehr",
        ["Default value unavailable"] = "Standardwert nicht verfügbar",
        ["Reverted to default"] = "Auf Standard zurückgesetzt",
        ["Saved value could not be decoded"] = "Gespeicherter Wert konnte nicht dekodiert werden",
        ["Override enabled"] = "Überschreibung aktiviert",
        ["Original value unavailable"] = "Ursprünglicher Wert nicht verfügbar",
        ["Override disabled (kept in Saved Tweaks)"] = "Überschreibung deaktiviert (in gespeicherten Tweaks behalten)",
        ["No saved tweaks"] = "Keine gespeicherten Tweaks",
        ["DISABLE ALL OVERRIDES"] = "ALLE ÜBERSCHREIBUNGEN DEAKTIVIEREN",
        ["ENABLE ALL OVERRIDES"] = "ALLE ÜBERSCHREIBUNGEN AKTIVIEREN",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Wähle einen geänderten Tweak, um ihn anzusehen, seinen Speicherort zu öffnen, ihn zu deaktivieren oder den Originalwert wiederherzustellen.",
        ["DISABLED"] = "DEAKTIVIERT",
        ["ENABLED"] = "AKTIVIERT",
        ["SAVED VALUE"] = "GESPEICHERTER WERT",
        ["ORIGINAL / DEFAULT VALUE"] = "ORIGINAL- / STANDARDWERT",
        ["ENABLE OVERRIDE"] = "ÜBERSCHREIBUNG AKTIVIEREN",
        ["DISABLE OVERRIDE"] = "ÜBERSCHREIBUNG DEAKTIVIEREN",
        ["OPEN LOCATION"] = "SPEICHERORT ÖFFNEN",
        ["REVERT TO DEFAULT"] = "AUF STANDARD ZURÜCKSETZEN",
        ["TABLE INSPECTOR"] = "TABELLENINSPEKTOR",
        ["VALUE INSPECTOR"] = "WERTINSPEKTOR",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "WERTTYP: TABELLE  (MIT PFEILTASTEN ÄNDERN)",
        ["Single-click selects  |  Double-click opens"] = "Einfachklick wählt  |  Doppelklick öffnet",
        ["This table is empty."] = "Diese Tabelle ist leer.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Wähle einen Wert oder eine Tabelle aus der Liste.\nEinfachklick zeigt eine Vorschau; Doppelklick öffnet die Tabelle.",
        ["This key will be removed (set to nil) when applied."] = "Dieser Schlüssel wird beim Anwenden entfernt (auf nil gesetzt).",
        ["An empty Lua table will replace the current value."] = "Eine leere Lua-Tabelle ersetzt den aktuellen Wert.",
        ["Click the value, type a number, then Apply."] = "Klicke auf den Wert, gib eine Zahl ein und wähle Anwenden.",
        ["Click the value to edit its text."] = "Klicke auf den Wert, um den Text zu bearbeiten.",
        ["BOOLEAN VALUE"] = "BOOL-WERT",
        ["TRUE  [ON]"] = "WAHR  [AN]",
        ["FALSE  [OFF]"] = "FALSCH  [AUS]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "FARBMISCHER  |  RGBA-REGLER",
        ["RED"] = "ROT",
        ["GREEN"] = "GRÜN",
        ["BLUE"] = "BLAU",
        ["ALPHA"] = "ALPHA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSITION / KOORDINATEN",
        ["ROTATION - DEGREES"] = "ROTATION - GRAD",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Dieser native Typ kann nicht sicher erstellt werden. Wähle oben einen anderen Werttyp.",
        ["APPLY"] = "ANWENDEN",
        ["DOUBLE-CLICK TO OPEN"] = "DOPPELKLICK ZUM ÖFFNEN",
        ["TweakData Browser Safety Mode"] = "TweakData Browser-Sicherheitsmodus",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "Die vorherige Spielsitzung endete unerwartet, während gespeicherte TweakData-Überschreibungen aktiv waren. Aus Sicherheitsgründen wurden alle Überschreibungen DEAKTIVIERT. Deine Änderungen bleiben erhalten und können einzeln in der Liste der geänderten Tweaks wieder aktiviert werden.",
        ["OK"] = "OK",
        ["TweakData Browser"] = "TweakData-Browser",
        ["NUMBER"] = "ZAHL",
        ["STRING"] = "TEXT",
        ["YAW"] = "GIEREN",
        ["PITCH"] = "NEIGEN",
        ["ROLL"] = "ROLLEN",
        ["[OFF] "] = "[AUS] ",
        ["TABLE - %s entries"] = "TABELLE - %s Einträge",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Gieren %.1f   Neigen %.1f   Rollen %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "SUCHE... %s GEPRÜFT / %s TREFFER%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s von %s     SEITE %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s VON %s  |  SEITE %s/%s",
        ["%s ENTRIES"] = "%s EINTRÄGE",
        ["CHANGED TWEAKDATA LIST (%s)"] = "GEÄNDERTE TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "ORIGINAL: %s",
        ["VALUE TYPE: %s"] = "WERTTYP: %s",
        ["Enabled %s saved tweaks"] = "%s gespeicherte Tweaks aktiviert",
        ["Disabled %s saved tweaks"] = "%s gespeicherte Tweaks deaktiviert",
        [" (%s skipped)"] = " (%s übersprungen)",
        ["CHANGED TWEAKDATA LIST  |  "] = "GEÄNDERTE TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "GLOBALE ERGEBNISSE  |  ",
        [" (LIMIT REACHED)"] = " (LIMIT ERREICHT)",
    },
    ["fr"] = {
        ["TWEAKDATA BROWSER 2.0"] = "NAVIGATEUR TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Rechercher dans tout tweak_data...",
        ["Filter this table..."] = "Filtrer cette table...",
        ["Type the selected value here..."] = "Saisir la valeur sélectionnée ici...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "HAUT / BAS  APERÇU    ENTRÉE  OUVRIR / MODIFIER    GAUCHE / DROITE  PAGE    ÉCHAP  ANNULER / RETOUR",
        ["ROOT"] = "RACINE",
        ["UP"] = "HAUT",
        ["CHANGED TWEAKDATA LIST"] = "TWEAKDATA MODIFIÉES",
        ["BACK [ESC]"] = "RETOUR [ÉCHAP]",
        ["PREV"] = "PRÉC.",
        ["NEXT"] = "SUIV.",
        ["Search saved tweaks..."] = "Rechercher les tweaks sauvegardés...",
        ["Auto-save enabled"] = "Sauvegarde automatique activée",
        ["Save failed"] = "Échec de la sauvegarde",
        ["Saved"] = "Enregistré",
        ["Type not saveable"] = "Ce type ne peut pas être sauvegardé",
        ["Enter a valid number"] = "Saisissez un nombre valide",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Les tables sont consultées, pas remplacées par une table vide. Choisissez un autre type pour la conversion.",
        ["Cannot save: original value type cannot be restored safely"] = "Impossible d’enregistrer : le type de valeur d’origine ne peut pas être restauré sans risque",
        ["This value cannot be serialized safely"] = "Cette valeur ne peut pas être sérialisée sans risque",
        ["Value matches default; override removed"] = "La valeur correspond à celle par défaut ; remplacement supprimé",
        ["WARNING: VALUE TYPE CHANGE"] = "AVERTISSEMENT : CHANGEMENT DU TYPE DE VALEUR",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "Changer %s en %s ?\nCela peut casser la logique du jeu, les menus ou les sauvegardes.\nLe jeu peut planter. Continuez seulement si vous acceptez le risque.",
        ["CONTINUE"] = "CONTINUER",
        ["CANCEL"] = "ANNULER",
        ["Tweak path no longer exists"] = "Le chemin du tweak n’existe plus",
        ["Default value unavailable"] = "Valeur par défaut indisponible",
        ["Reverted to default"] = "Valeur par défaut restaurée",
        ["Saved value could not be decoded"] = "Impossible de décoder la valeur enregistrée",
        ["Override enabled"] = "Remplacement activé",
        ["Original value unavailable"] = "Valeur d’origine indisponible",
        ["Override disabled (kept in Saved Tweaks)"] = "Remplacement désactivé (conservé dans les tweaks enregistrés)",
        ["No saved tweaks"] = "Aucun tweak enregistré",
        ["DISABLE ALL OVERRIDES"] = "DÉSACTIVER TOUS LES REMPLACEMENTS",
        ["ENABLE ALL OVERRIDES"] = "ACTIVER TOUS LES REMPLACEMENTS",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Sélectionnez un tweak modifié pour l’inspecter, ouvrir son emplacement, le désactiver ou restaurer sa valeur d’origine.",
        ["DISABLED"] = "DÉSACTIVÉ",
        ["ENABLED"] = "ACTIVÉ",
        ["SAVED VALUE"] = "VALEUR ENREGISTRÉE",
        ["ORIGINAL / DEFAULT VALUE"] = "VALEUR D’ORIGINE / PAR DÉFAUT",
        ["ENABLE OVERRIDE"] = "ACTIVER LE REMPLACEMENT",
        ["DISABLE OVERRIDE"] = "DÉSACTIVER LE REMPLACEMENT",
        ["OPEN LOCATION"] = "OUVRIR L’EMPLACEMENT",
        ["REVERT TO DEFAULT"] = "RÉTABLIR PAR DÉFAUT",
        ["TABLE INSPECTOR"] = "INSPECTEUR DE TABLE",
        ["VALUE INSPECTOR"] = "INSPECTEUR DE VALEUR",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "TYPE DE VALEUR : TABLE  (UTILISEZ LES FLÈCHES)",
        ["Single-click selects  |  Double-click opens"] = "Clic simple : sélectionner  |  Double-clic : ouvrir",
        ["This table is empty."] = "Cette table est vide.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Sélectionnez une valeur ou une table dans la liste.\nUn clic affiche l’aperçu ; un double-clic ouvre la table.",
        ["This key will be removed (set to nil) when applied."] = "Cette clé sera supprimée (définie sur nil) lors de l’application.",
        ["An empty Lua table will replace the current value."] = "Une table Lua vide remplacera la valeur actuelle.",
        ["Click the value, type a number, then Apply."] = "Cliquez sur la valeur, saisissez un nombre, puis appliquez.",
        ["Click the value to edit its text."] = "Cliquez sur la valeur pour modifier son texte.",
        ["BOOLEAN VALUE"] = "VALEUR BOOLÉENNE",
        ["TRUE  [ON]"] = "VRAI  [ACTIVÉ]",
        ["FALSE  [OFF]"] = "FAUX  [DÉSACTIVÉ]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "MÉLANGEUR DE COULEURS  |  CURSEURS RVBA",
        ["RED"] = "ROUGE",
        ["GREEN"] = "VERT",
        ["BLUE"] = "BLEU",
        ["ALPHA"] = "ALPHA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSITION / COORDONNÉES",
        ["ROTATION - DEGREES"] = "ROTATION - DEGRÉS",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Ce type natif ne peut pas être créé sans risque. Choisissez un autre type ci-dessus.",
        ["APPLY"] = "APPLIQUER",
        ["DOUBLE-CLICK TO OPEN"] = "DOUBLE-CLIC POUR OUVRIR",
        ["TweakData Browser Safety Mode"] = "Mode sécurité de TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "La session précédente s’est terminée de façon inattendue alors que des remplacements TweakData étaient actifs. Par sécurité, tous les remplacements ont été DÉSACTIVÉS. Vos modifications sont conservées et peuvent être réactivées individuellement dans la liste des tweaks modifiés.",
        ["OK"] = "OK",
        ["TweakData Browser"] = "Navigateur TweakData",
        ["NUMBER"] = "NOMBRE",
        ["STRING"] = "TEXTE",
        ["YAW"] = "LACET",
        ["PITCH"] = "TANGAGE",
        ["ROLL"] = "ROULIS",
        ["[OFF] "] = "[OFF] ",
        ["TABLE - %s entries"] = "TABLE - %s entrées",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RVBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Lacet %.1f   Tangage %.1f   Roulis %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "RECHERCHE... %s ANALYSÉS / %s RÉSULTATS%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s sur %s     PAGE %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s SUR %s  |  PAGE %s/%s",
        ["%s ENTRIES"] = "%s ENTRÉES",
        ["CHANGED TWEAKDATA LIST (%s)"] = "TWEAKDATA MODIFIÉES (%s)",
        ["ORIGINAL: %s"] = "ORIGINE : %s",
        ["VALUE TYPE: %s"] = "TYPE DE VALEUR : %s",
        ["Enabled %s saved tweaks"] = "%s tweaks enregistrés activés",
        ["Disabled %s saved tweaks"] = "%s tweaks enregistrés désactivés",
        [" (%s skipped)"] = " (%s ignorés)",
        ["CHANGED TWEAKDATA LIST  |  "] = "TWEAKDATA MODIFIÉES  |  ",
        ["GLOBAL RESULTS  |  "] = "RÉSULTATS GLOBAUX  |  ",
        [" (LIMIT REACHED)"] = " (LIMITE ATTEINTE)",
    },
    ["it"] = {
        ["TWEAKDATA BROWSER 2.0"] = "BROWSER TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Cerca in tutto tweak_data...",
        ["Filter this table..."] = "Filtra questa tabella...",
        ["Type the selected value here..."] = "Inserisci qui il valore selezionato...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "SU / GIÙ  ANTEPRIMA    INVIO  APRI / MODIFICA    SINISTRA / DESTRA  PAGINA    ESC  ANNULLA / INDIETRO",
        ["ROOT"] = "RADICE",
        ["UP"] = "SU",
        ["CHANGED TWEAKDATA LIST"] = "TWEAKDATA MODIFICATE",
        ["BACK [ESC]"] = "INDIETRO [ESC]",
        ["PREV"] = "PREC.",
        ["NEXT"] = "SUCC.",
        ["Search saved tweaks..."] = "Cerca i tweak salvati...",
        ["Auto-save enabled"] = "Salvataggio automatico attivo",
        ["Save failed"] = "Salvataggio non riuscito",
        ["Saved"] = "Salvato",
        ["Type not saveable"] = "Questo tipo non può essere salvato",
        ["Enter a valid number"] = "Inserisci un numero valido",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Le tabelle si esplorano, non si sostituiscono con una tabella vuota. Scegli un altro tipo per convertirle.",
        ["Cannot save: original value type cannot be restored safely"] = "Impossibile salvare: il tipo di valore originale non può essere ripristinato in sicurezza",
        ["This value cannot be serialized safely"] = "Questo valore non può essere serializzato in sicurezza",
        ["Value matches default; override removed"] = "Il valore corrisponde a quello predefinito; override rimosso",
        ["WARNING: VALUE TYPE CHANGE"] = "ATTENZIONE: MODIFICA DEL TIPO DI VALORE",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "Cambiare %s in %s?\nQuesto può compromettere la logica del gioco, i menu o i salvataggi.\nIl gioco potrebbe bloccarsi. Continua solo se accetti il rischio.",
        ["CONTINUE"] = "CONTINUA",
        ["CANCEL"] = "ANNULLA",
        ["Tweak path no longer exists"] = "Il percorso del tweak non esiste più",
        ["Default value unavailable"] = "Valore predefinito non disponibile",
        ["Reverted to default"] = "Ripristinato il valore predefinito",
        ["Saved value could not be decoded"] = "Impossibile decodificare il valore salvato",
        ["Override enabled"] = "Override attivato",
        ["Original value unavailable"] = "Valore originale non disponibile",
        ["Override disabled (kept in Saved Tweaks)"] = "Override disattivato (mantenuto nei tweak salvati)",
        ["No saved tweaks"] = "Nessun tweak salvato",
        ["DISABLE ALL OVERRIDES"] = "DISATTIVA TUTTI GLI OVERRIDE",
        ["ENABLE ALL OVERRIDES"] = "ATTIVA TUTTI GLI OVERRIDE",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Seleziona un tweak modificato per esaminarlo, aprirne la posizione, disattivarlo o ripristinare il valore originale.",
        ["DISABLED"] = "DISATTIVATO",
        ["ENABLED"] = "ATTIVO",
        ["SAVED VALUE"] = "VALORE SALVATO",
        ["ORIGINAL / DEFAULT VALUE"] = "VALORE ORIGINALE / PREDEFINITO",
        ["ENABLE OVERRIDE"] = "ATTIVA OVERRIDE",
        ["DISABLE OVERRIDE"] = "DISATTIVA OVERRIDE",
        ["OPEN LOCATION"] = "APRI POSIZIONE",
        ["REVERT TO DEFAULT"] = "RIPRISTINA PREDEFINITO",
        ["TABLE INSPECTOR"] = "ISPETTORE TABELLA",
        ["VALUE INSPECTOR"] = "ISPETTORE VALORE",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "TIPO VALORE: TABELLA  (USA LE FRECCE)",
        ["Single-click selects  |  Double-click opens"] = "Clic singolo seleziona  |  Doppio clic apre",
        ["This table is empty."] = "Questa tabella è vuota.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Seleziona un valore o una tabella dall’elenco.\nUn clic mostra l’anteprima; doppio clic apre la tabella.",
        ["This key will be removed (set to nil) when applied."] = "Questa chiave verrà rimossa (impostata su nil) quando applicata.",
        ["An empty Lua table will replace the current value."] = "Una tabella Lua vuota sostituirà il valore corrente.",
        ["Click the value, type a number, then Apply."] = "Clicca sul valore, inserisci un numero e premi Applica.",
        ["Click the value to edit its text."] = "Clicca sul valore per modificarne il testo.",
        ["BOOLEAN VALUE"] = "VALORE BOOLEANO",
        ["TRUE  [ON]"] = "VERO  [ON]",
        ["FALSE  [OFF]"] = "FALSO  [OFF]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "MISCELATORE COLORE  |  CURSORI RGBA",
        ["RED"] = "ROSSO",
        ["GREEN"] = "VERDE",
        ["BLUE"] = "BLU",
        ["ALPHA"] = "ALFA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSIZIONE / COORDINATE",
        ["ROTATION - DEGREES"] = "ROTAZIONE - GRADI",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Questo tipo nativo non può essere creato in sicurezza. Scegli un altro tipo sopra.",
        ["APPLY"] = "APPLICA",
        ["DOUBLE-CLICK TO OPEN"] = "DOPPIO CLIC PER APRIRE",
        ["TweakData Browser Safety Mode"] = "Modalità sicurezza TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "La sessione precedente si è chiusa in modo imprevisto mentre erano attivi degli override TweakData. Per sicurezza, tutti gli override sono stati DISATTIVATI. Le modifiche sono state conservate e possono essere riattivate singolarmente nell’elenco dei tweak modificati.",
        ["OK"] = "OK",
        ["TweakData Browser"] = "Browser TweakData",
        ["NUMBER"] = "NUMERO",
        ["STRING"] = "TESTO",
        ["YAW"] = "IMBARDATA",
        ["PITCH"] = "BECCHEGGIO",
        ["ROLL"] = "ROLLIO",
        ["[OFF] "] = "[OFF] ",
        ["TABLE - %s entries"] = "TABELLA - %s voci",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Imbardata %.1f   Beccheggio %.1f   Rollio %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "RICERCA... %s ANALIZZATI / %s RISULTATI%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s di %s     PAGINA %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s DI %s  |  PAGINA %s/%s",
        ["%s ENTRIES"] = "%s VOCI",
        ["CHANGED TWEAKDATA LIST (%s)"] = "TWEAKDATA MODIFICATE (%s)",
        ["ORIGINAL: %s"] = "ORIGINALE: %s",
        ["VALUE TYPE: %s"] = "TIPO VALORE: %s",
        ["Enabled %s saved tweaks"] = "Attivati %s tweak salvati",
        ["Disabled %s saved tweaks"] = "Disattivati %s tweak salvati",
        [" (%s skipped)"] = " (%s ignorati)",
        ["CHANGED TWEAKDATA LIST  |  "] = "TWEAKDATA MODIFICATE  |  ",
        ["GLOBAL RESULTS  |  "] = "RISULTATI GLOBALI  |  ",
        [" (LIMIT REACHED)"] = " (LIMITE RAGGIUNTO)",
    },
    ["es"] = {
        ["TWEAKDATA BROWSER 2.0"] = "NAVEGADOR TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Buscar en todo tweak_data...",
        ["Filter this table..."] = "Filtrar esta tabla...",
        ["Type the selected value here..."] = "Escribe aquí el valor seleccionado...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "ARRIBA / ABAJO  VISTA PREVIA    ENTER  ABRIR / EDITAR    IZQUIERDA / DERECHA  PÁGINA    ESC  CANCELAR / VOLVER",
        ["ROOT"] = "RAÍZ",
        ["UP"] = "SUBIR",
        ["CHANGED TWEAKDATA LIST"] = "TWEAKDATA MODIFICADOS",
        ["BACK [ESC]"] = "VOLVER [ESC]",
        ["PREV"] = "ANT.",
        ["NEXT"] = "SIG.",
        ["Search saved tweaks..."] = "Buscar tweaks guardados...",
        ["Auto-save enabled"] = "Guardado automático activado",
        ["Save failed"] = "Error al guardar",
        ["Saved"] = "Guardado",
        ["Type not saveable"] = "Este tipo no se puede guardar",
        ["Enter a valid number"] = "Introduce un número válido",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Las tablas se exploran; no se reemplazan por una tabla vacía. Elige otro tipo para convertirla.",
        ["Cannot save: original value type cannot be restored safely"] = "No se puede guardar: el tipo de valor original no se puede restaurar de forma segura",
        ["This value cannot be serialized safely"] = "Este valor no se puede serializar de forma segura",
        ["Value matches default; override removed"] = "El valor coincide con el predeterminado; cambio eliminado",
        ["WARNING: VALUE TYPE CHANGE"] = "ADVERTENCIA: CAMBIO DEL TIPO DE VALOR",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "¿Cambiar %s por %s?\nEsto puede romper la lógica del juego, los menús o los datos guardados.\nEl juego podría cerrarse. Continúa solo si aceptas el riesgo.",
        ["CONTINUE"] = "CONTINUAR",
        ["CANCEL"] = "CANCELAR",
        ["Tweak path no longer exists"] = "La ruta del tweak ya no existe",
        ["Default value unavailable"] = "Valor predeterminado no disponible",
        ["Reverted to default"] = "Restaurado el valor predeterminado",
        ["Saved value could not be decoded"] = "No se pudo descodificar el valor guardado",
        ["Override enabled"] = "Cambio activado",
        ["Original value unavailable"] = "Valor original no disponible",
        ["Override disabled (kept in Saved Tweaks)"] = "Cambio desactivado (se conserva en los tweaks guardados)",
        ["No saved tweaks"] = "No hay tweaks guardados",
        ["DISABLE ALL OVERRIDES"] = "DESACTIVAR TODOS LOS CAMBIOS",
        ["ENABLE ALL OVERRIDES"] = "ACTIVAR TODOS LOS CAMBIOS",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Selecciona un tweak modificado para inspeccionarlo, abrir su ubicación, desactivarlo o restaurar su valor original.",
        ["DISABLED"] = "DESACTIVADO",
        ["ENABLED"] = "ACTIVADO",
        ["SAVED VALUE"] = "VALOR GUARDADO",
        ["ORIGINAL / DEFAULT VALUE"] = "VALOR ORIGINAL / PREDETERMINADO",
        ["ENABLE OVERRIDE"] = "ACTIVAR CAMBIO",
        ["DISABLE OVERRIDE"] = "DESACTIVAR CAMBIO",
        ["OPEN LOCATION"] = "ABRIR UBICACIÓN",
        ["REVERT TO DEFAULT"] = "RESTAURAR PREDETERMINADO",
        ["TABLE INSPECTOR"] = "INSPECTOR DE TABLAS",
        ["VALUE INSPECTOR"] = "INSPECTOR DE VALORES",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "TIPO DE VALOR: TABLA  (USA LAS FLECHAS)",
        ["Single-click selects  |  Double-click opens"] = "Un clic selecciona  |  Doble clic abre",
        ["This table is empty."] = "Esta tabla está vacía.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Selecciona un valor o una tabla de la lista.\nUn clic muestra una vista previa; dos clics abren la tabla.",
        ["This key will be removed (set to nil) when applied."] = "Esta clave se eliminará (se establecerá en nil) al aplicar.",
        ["An empty Lua table will replace the current value."] = "Una tabla Lua vacía reemplazará el valor actual.",
        ["Click the value, type a number, then Apply."] = "Haz clic en el valor, escribe un número y pulsa Aplicar.",
        ["Click the value to edit its text."] = "Haz clic en el valor para editar el texto.",
        ["BOOLEAN VALUE"] = "VALOR BOOLEANO",
        ["TRUE  [ON]"] = "VERDADERO  [ACTIVO]",
        ["FALSE  [OFF]"] = "FALSO  [INACTIVO]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "MEZCLADOR DE COLOR  |  DESLIZADORES RGBA",
        ["RED"] = "ROJO",
        ["GREEN"] = "VERDE",
        ["BLUE"] = "AZUL",
        ["ALPHA"] = "ALFA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSICIÓN / COORDENADAS",
        ["ROTATION - DEGREES"] = "ROTACIÓN - GRADOS",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Este tipo nativo no se puede construir de forma segura. Elige otro tipo arriba.",
        ["APPLY"] = "APLICAR",
        ["DOUBLE-CLICK TO OPEN"] = "DOBLE CLIC PARA ABRIR",
        ["TweakData Browser Safety Mode"] = "Modo seguro de TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "La sesión anterior terminó inesperadamente mientras había cambios de TweakData activados. Como medida de seguridad, todos los cambios se han DESACTIVADO. Tus ediciones se conservaron y puedes volver a activarlas individualmente en la lista de tweaks modificados.",
        ["OK"] = "ACEPTAR",
        ["TweakData Browser"] = "Navegador TweakData",
        ["NUMBER"] = "NÚMERO",
        ["STRING"] = "TEXTO",
        ["YAW"] = "GUIÑADA",
        ["PITCH"] = "CABECEO",
        ["ROLL"] = "ALABEO",
        ["[OFF] "] = "[OFF] ",
        ["TABLE - %s entries"] = "TABLA - %s entradas",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Guiñada %.1f   Cabeceo %.1f   Alabeo %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "BUSCANDO... %s EXAMINADOS / %s COINCIDENCIAS%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s de %s     PÁGINA %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s DE %s  |  PÁGINA %s/%s",
        ["%s ENTRIES"] = "%s ENTRADAS",
        ["CHANGED TWEAKDATA LIST (%s)"] = "TWEAKDATA MODIFICADOS (%s)",
        ["ORIGINAL: %s"] = "ИСХОДНЫЙ ТИП: %s",
        ["VALUE TYPE: %s"] = "ТИП ЗНАЧЕНИЯ: %s",
        ["Enabled %s saved tweaks"] = "Se activaron %s tweaks guardados",
        ["Disabled %s saved tweaks"] = "Se desactivaron %s tweaks guardados",
        [" (%s skipped)"] = " (%s omitidos)",
        ["CHANGED TWEAKDATA LIST  |  "] = "TWEAKDATA MODIFICADOS  |  ",
        ["GLOBAL RESULTS  |  "] = "RESULTADOS GLOBALES  |  ",
        [" (LIMIT REACHED)"] = " (LÍMITE ALCANZADO)",
    },
    ["nl"] = {
        ["TWEAKDATA BROWSER 2.0"] = "TWEAKDATA-BROWSER 2.0",
        ["Search all tweak_data..."] = "Zoek in alle tweak_data...",
        ["Filter this table..."] = "Deze tabel filteren...",
        ["Type the selected value here..."] = "Voer de geselecteerde waarde hier in...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "OMHOOG / OMLAAG  VOORBEELD    ENTER  OPENEN / BEWERKEN    LINKS / RECHTS  PAGINA    ESC  ANNULEREN / TERUG",
        ["ROOT"] = "BASIS",
        ["UP"] = "OMHOOG",
        ["CHANGED TWEAKDATA LIST"] = "GEWIJZIGDE TWEAKDATA",
        ["BACK [ESC]"] = "TERUG [ESC]",
        ["PREV"] = "VORIGE",
        ["NEXT"] = "VOLGENDE",
        ["Search saved tweaks..."] = "Opgeslagen tweaks zoeken...",
        ["Auto-save enabled"] = "Automatisch opslaan ingeschakeld",
        ["Save failed"] = "Opslaan mislukt",
        ["Saved"] = "Opgeslagen",
        ["Type not saveable"] = "Dit type kan niet worden opgeslagen",
        ["Enter a valid number"] = "Voer een geldig getal in",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Tabellen worden bekeken en niet vervangen door een lege tabel. Kies een ander type om te converteren.",
        ["Cannot save: original value type cannot be restored safely"] = "Opslaan mislukt: het oorspronkelijke waardetype kan niet veilig worden hersteld",
        ["This value cannot be serialized safely"] = "Deze waarde kan niet veilig worden geserialiseerd",
        ["Value matches default; override removed"] = "Waarde is gelijk aan standaard; override verwijderd",
        ["WARNING: VALUE TYPE CHANGE"] = "WAARSCHUWING: WIJZIGING VAN WAARDETYPE",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "%s wijzigen naar %s?\nDit kan de game-logica, menu’s of opgeslagen gegevens beschadigen.\nDe game kan crashen. Ga alleen verder als je het risico accepteert.",
        ["CONTINUE"] = "DOORGAAN",
        ["CANCEL"] = "ANNULEREN",
        ["Tweak path no longer exists"] = "Het tweak-pad bestaat niet meer",
        ["Default value unavailable"] = "Standaardwaarde niet beschikbaar",
        ["Reverted to default"] = "Teruggezet naar standaard",
        ["Saved value could not be decoded"] = "Opgeslagen waarde kon niet worden gedecodeerd",
        ["Override enabled"] = "Override ingeschakeld",
        ["Original value unavailable"] = "Oorspronkelijke waarde niet beschikbaar",
        ["Override disabled (kept in Saved Tweaks)"] = "Override uitgeschakeld (bewaard bij opgeslagen tweaks)",
        ["No saved tweaks"] = "Geen opgeslagen tweaks",
        ["DISABLE ALL OVERRIDES"] = "ALLE OVERRIDES UITSCHAKELEN",
        ["ENABLE ALL OVERRIDES"] = "ALLE OVERRIDES INSCHAKELEN",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Selecteer een gewijzigde tweak om deze te bekijken, de locatie te openen, uit te schakelen of de oorspronkelijke waarde te herstellen.",
        ["DISABLED"] = "UITGESCHAKELD",
        ["ENABLED"] = "INGESCHAKELD",
        ["SAVED VALUE"] = "OPGESLAGEN WAARDE",
        ["ORIGINAL / DEFAULT VALUE"] = "OORSPRONKELIJKE / STANDAARDWAARDE",
        ["ENABLE OVERRIDE"] = "OVERRIDE INSCHAKELEN",
        ["DISABLE OVERRIDE"] = "OVERRIDE UITSCHAKELEN",
        ["OPEN LOCATION"] = "LOCATIE OPENEN",
        ["REVERT TO DEFAULT"] = "TERUG NAAR STANDAARD",
        ["TABLE INSPECTOR"] = "TABELINSPECTOR",
        ["VALUE INSPECTOR"] = "WAARDE-INSPECTOR",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "WAARDETYPE: TABEL  (GEBRUIK PIJLEN)",
        ["Single-click selects  |  Double-click opens"] = "Eén klik selecteert  |  Dubbelklik opent",
        ["This table is empty."] = "Deze tabel is leeg.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Selecteer een waarde of tabel uit de lijst.\nEén klik toont een voorbeeld; dubbelklik opent de tabel.",
        ["This key will be removed (set to nil) when applied."] = "Deze sleutel wordt verwijderd (op nil gezet) bij toepassen.",
        ["An empty Lua table will replace the current value."] = "Een lege Lua-tabel vervangt de huidige waarde.",
        ["Click the value, type a number, then Apply."] = "Klik op de waarde, typ een getal en kies Toepassen.",
        ["Click the value to edit its text."] = "Klik op de waarde om de tekst te bewerken.",
        ["BOOLEAN VALUE"] = "BOOLEAANSE WAARDE",
        ["TRUE  [ON]"] = "WAAR  [AAN]",
        ["FALSE  [OFF]"] = "ONWAAR  [UIT]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "KLEURMIXER  |  RGBA-SCHUIVEN",
        ["RED"] = "ROOD",
        ["GREEN"] = "GROEN",
        ["BLUE"] = "BLAUW",
        ["ALPHA"] = "ALFA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSITIE / COÖRDINATEN",
        ["ROTATION - DEGREES"] = "ROTATIE - GRADEN",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Dit native type kan niet veilig worden aangemaakt. Kies hierboven een ander waardetype.",
        ["APPLY"] = "TOEPASSEN",
        ["DOUBLE-CLICK TO OPEN"] = "DUBBELKLIK OM TE OPENEN",
        ["TweakData Browser Safety Mode"] = "TweakData Browser-veiligheidsmodus",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "De vorige gamesessie is onverwacht beëindigd terwijl TweakData-overrides actief waren. Als veiligheidsmaatregel zijn alle overrides UITGESCHAKELD. Je wijzigingen zijn bewaard en kunnen afzonderlijk opnieuw worden ingeschakeld in de lijst met gewijzigde tweaks.",
        ["OK"] = "OK",
        ["TweakData Browser"] = "TweakData-browser",
        ["NUMBER"] = "GETAL",
        ["STRING"] = "TEKST",
        ["YAW"] = "YAW",
        ["PITCH"] = "PITCH",
        ["ROLL"] = "ROLL",
        ["[OFF] "] = "[UIT] ",
        ["TABLE - %s entries"] = "TABEL - %s items",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Yaw %.1f   Pitch %.1f   Roll %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "ZOEKEN... %s GESCAND / %s RESULTATEN%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s van %s     PAGINA %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s VAN %s  |  PAGINA %s/%s",
        ["%s ENTRIES"] = "%s ITEMS",
        ["CHANGED TWEAKDATA LIST (%s)"] = "GEWIJZIGDE TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "OORSPRONKELIJK: %s",
        ["VALUE TYPE: %s"] = "WAARDETYPE: %s",
        ["Enabled %s saved tweaks"] = "%s opgeslagen tweaks ingeschakeld",
        ["Disabled %s saved tweaks"] = "%s opgeslagen tweaks uitgeschakeld",
        [" (%s skipped)"] = " (%s overgeslagen)",
        ["CHANGED TWEAKDATA LIST  |  "] = "GEWIJZIGDE TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "GLOBALE RESULTATEN  |  ",
        [" (LIMIT REACHED)"] = " (LIMIET BEREIKT)",
    },
    ["ru"] = {
        ["TWEAKDATA BROWSER 2.0"] = "БРАУЗЕР TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Поиск по всей tweak_data...",
        ["Filter this table..."] = "Фильтр этой таблицы...",
        ["Type the selected value here..."] = "Введите выбранное значение здесь...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "ВВЕРХ / ВНИЗ  ПРОСМОТР    ENTER  ОТКРЫТЬ / ИЗМЕНИТЬ    ВЛЕВО / ВПРАВО  СТРАНИЦА    ESC  ОТМЕНА / НАЗАД",
        ["ROOT"] = "КОРЕНЬ",
        ["UP"] = "ВВЕРХ",
        ["CHANGED TWEAKDATA LIST"] = "ИЗМЕНЁННЫЕ TWEAKDATA",
        ["BACK [ESC]"] = "НАЗАД [ESC]",
        ["PREV"] = "НАЗАД",
        ["NEXT"] = "ДАЛЕЕ",
        ["Search saved tweaks..."] = "Поиск сохранённых твиков...",
        ["Auto-save enabled"] = "Автосохранение включено",
        ["Save failed"] = "Не удалось сохранить",
        ["Saved"] = "Сохранено",
        ["Type not saveable"] = "Этот тип нельзя сохранить",
        ["Enter a valid number"] = "Введите корректное число",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Таблицы предназначены для просмотра, а не замены пустой таблицей. Для преобразования выберите другой тип.",
        ["Cannot save: original value type cannot be restored safely"] = "Сохранение невозможно: исходный тип значения нельзя безопасно восстановить",
        ["This value cannot be serialized safely"] = "Это значение нельзя безопасно сериализовать",
        ["Value matches default; override removed"] = "Значение совпадает со стандартным; переопределение удалено",
        ["WARNING: VALUE TYPE CHANGE"] = "ВНИМАНИЕ: ИЗМЕНЕНИЕ ТИПА ЗНАЧЕНИЯ",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "Изменить %s на %s?\nЭто может нарушить логику игры, меню или сохранённые данные.\nИгра может вылететь. Продолжайте, только если принимаете риск.",
        ["CONTINUE"] = "ПРОДОЛЖИТЬ",
        ["CANCEL"] = "ОТМЕНА",
        ["Tweak path no longer exists"] = "Путь твика больше не существует",
        ["Default value unavailable"] = "Исходное значение недоступно",
        ["Reverted to default"] = "Восстановлено исходное значение",
        ["Saved value could not be decoded"] = "Не удалось декодировать сохранённое значение",
        ["Override enabled"] = "Переопределение включено",
        ["Original value unavailable"] = "Исходное значение недоступно",
        ["Override disabled (kept in Saved Tweaks)"] = "Переопределение отключено (запись сохранена)",
        ["No saved tweaks"] = "Сохранённых твиков нет",
        ["DISABLE ALL OVERRIDES"] = "ОТКЛЮЧИТЬ ВСЕ ПЕРЕОПРЕДЕЛЕНИЯ",
        ["ENABLE ALL OVERRIDES"] = "ВКЛЮЧИТЬ ВСЕ ПЕРЕОПРЕДЕЛЕНИЯ",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Выберите изменённый твик, чтобы просмотреть его, открыть расположение, отключить или восстановить исходное значение.",
        ["DISABLED"] = "ОТКЛЮЧЕНО",
        ["ENABLED"] = "ВКЛЮЧЕНО",
        ["SAVED VALUE"] = "СОХРАНЁННОЕ ЗНАЧЕНИЕ",
        ["ORIGINAL / DEFAULT VALUE"] = "ИСХОДНОЕ / СТАНДАРТНОЕ ЗНАЧЕНИЕ",
        ["ENABLE OVERRIDE"] = "ВКЛЮЧИТЬ ПЕРЕОПРЕДЕЛЕНИЕ",
        ["DISABLE OVERRIDE"] = "ОТКЛЮЧИТЬ ПЕРЕОПРЕДЕЛЕНИЕ",
        ["OPEN LOCATION"] = "ОТКРЫТЬ РАСПОЛОЖЕНИЕ",
        ["REVERT TO DEFAULT"] = "ВОССТАНОВИТЬ ПО УМОЛЧАНИЮ",
        ["TABLE INSPECTOR"] = "ИНСПЕКТОР ТАБЛИЦЫ",
        ["VALUE INSPECTOR"] = "ИНСПЕКТОР ЗНАЧЕНИЙ",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "ТИП ЗНАЧЕНИЯ: ТАБЛИЦА  (МЕНЯЙТЕ СТРЕЛКАМИ)",
        ["Single-click selects  |  Double-click opens"] = "Один клик - выбрать  |  Двойной клик - открыть",
        ["This table is empty."] = "Эта таблица пуста.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Выберите значение или таблицу из списка.\nОдин клик показывает предпросмотр; двойной - открывает таблицу.",
        ["This key will be removed (set to nil) when applied."] = "Этот ключ будет удалён (получит nil) при применении.",
        ["An empty Lua table will replace the current value."] = "Текущие значение будет заменено пустой Lua-таблицей.",
        ["Click the value, type a number, then Apply."] = "Нажмите на значение, введите число и нажмите «Применить».",
        ["Click the value to edit its text."] = "Нажмите на значение, чтобы изменить текст.",
        ["BOOLEAN VALUE"] = "ЛОГИЧЕСКОЕ ЗНАЧЕНИЕ",
        ["TRUE  [ON]"] = "ИСТИНА  [ВКЛ]",
        ["FALSE  [OFF]"] = "ЛОЖЬ  [ВЫКЛ]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "СМЕШИВАНИЕ ЦВЕТА  |  СЛАЙДЕРЫ RGBA",
        ["RED"] = "КРАСНЫЙ",
        ["GREEN"] = "ЗЕЛЁНЫЙ",
        ["BLUE"] = "СИНИЙ",
        ["ALPHA"] = "АЛЬФА",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - ПОЗИЦИЯ / КООРДИНАТЫ",
        ["ROTATION - DEGREES"] = "ПОВОРОТ - ГРАДУСЫ",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Этот нативный тип нельзя безопасно создать. Выберите другой тип значения выше.",
        ["APPLY"] = "ПРИМЕНИТЬ",
        ["DOUBLE-CLICK TO OPEN"] = "ДВОЙНОЙ КЛИК - ОТКРЫТЬ",
        ["TweakData Browser Safety Mode"] = "Безопасный режим TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "Предыдущая игровая сессия завершилась неожиданно, когда были включены переопределения TweakData. В целях безопасности все переопределения ОТКЛЮЧЕНЫ. Ваши изменения сохранены; их можно включать по отдельности в списке изменённых твиков.",
        ["OK"] = "ОК",
        ["TweakData Browser"] = "Браузер TweakData",
        ["NUMBER"] = "ЧИСЛО",
        ["STRING"] = "СТРОКА",
        ["YAW"] = "РЫСКАНИЕ",
        ["PITCH"] = "ТАНГАЖ",
        ["ROLL"] = "КРЕН",
        ["[OFF] "] = "[ВЫКЛ] ",
        ["TABLE - %s entries"] = "ТАБЛИЦА - %s элементов",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Рыскание %.1f   Тангаж %.1f   Крен %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "ПОИСК... ПРОВЕРЕНО %s / НАЙДЕНО %s%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s из %s     СТРАНИЦА %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s ИЗ %s  |  СТРАНИЦА %s/%s",
        ["%s ENTRIES"] = "%s ЭЛЕМЕНТОВ",
        ["CHANGED TWEAKDATA LIST (%s)"] = "ИЗМЕНЁННЫЕ TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "ИСХОДНЫЙ ТИП: %s",
        ["VALUE TYPE: %s"] = "ТИП ЗНАЧЕНИЯ: %s",
        ["Enabled %s saved tweaks"] = "Включено твиков: %s",
        ["Disabled %s saved tweaks"] = "Отключено твиков: %s",
        [" (%s skipped)"] = " (пропущено: %s)",
        ["CHANGED TWEAKDATA LIST  |  "] = "ИЗМЕНЁННЫЕ TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "РЕЗУЛЬТАТЫ ГЛОБАЛЬНОГО ПОИСКА  |  ",
        [" (LIMIT REACHED)"] = " (ДОСТИГНУТ ЛИМИТ)",
    },
    ["ja"] = {
        ["TWEAKDATA BROWSER 2.0"] = "TWEAKDATA ブラウザー 2.0",
        ["Search all tweak_data..."] = "tweak_data 全体を検索...",
        ["Filter this table..."] = "このテーブルを絞り込む...",
        ["Type the selected value here..."] = "選択した値をここに入力...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "上 / 下  プレビュー    ENTER  開く / 編集    左 / 右  ページ    ESC  キャンセル / 戻る",
        ["ROOT"] = "ルート",
        ["UP"] = "上へ",
        ["CHANGED TWEAKDATA LIST"] = "変更済み TWEAKDATA",
        ["BACK [ESC]"] = "戻る [ESC]",
        ["PREV"] = "前へ",
        ["NEXT"] = "次へ",
        ["Search saved tweaks..."] = "保存済み tweak を検索...",
        ["Auto-save enabled"] = "自動保存が有効",
        ["Save failed"] = "保存に失敗しました",
        ["Saved"] = "保存しました",
        ["Type not saveable"] = "この型は保存できません",
        ["Enter a valid number"] = "有効な数値を入力してください",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "テーブルは閲覧用です。空のテーブルには置き換えられません。変換するには別の型を選んでください。",
        ["Cannot save: original value type cannot be restored safely"] = "保存できません：元の値の型を安全に復元できません",
        ["This value cannot be serialized safely"] = "この値は安全にシリアライズできません",
        ["Value matches default; override removed"] = "既定値と一致したため、上書きを削除しました",
        ["WARNING: VALUE TYPE CHANGE"] = "警告：値の型を変更",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "%s を %s に変更しますか？\nゲームのロジック、メニュー、セーブデータが壊れる可能性があります。\nゲームがクラッシュする場合があります。リスクを理解したうえで続行してください。",
        ["CONTINUE"] = "続行",
        ["CANCEL"] = "キャンセル",
        ["Tweak path no longer exists"] = "Tweak のパスが存在しません",
        ["Default value unavailable"] = "デフォルト値を利用できません",
        ["Reverted to default"] = "デフォルトに戻しました",
        ["Saved value could not be decoded"] = "保存された値をデコードできませんでした",
        ["Override enabled"] = "上書きを有効化しました",
        ["Original value unavailable"] = "元の値を利用できません",
        ["Override disabled (kept in Saved Tweaks)"] = "上書きを無効化しました（保存済み Tweak に保持）",
        ["No saved tweaks"] = "保存済み Tweak はありません",
        ["DISABLE ALL OVERRIDES"] = "すべての上書きを無効化",
        ["ENABLE ALL OVERRIDES"] = "すべての上書きを有効化",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "変更した Tweak を選択すると、内容の確認、場所を開く、無効化、元の値への復元ができます。",
        ["DISABLED"] = "無効",
        ["ENABLED"] = "有効",
        ["SAVED VALUE"] = "保存値",
        ["ORIGINAL / DEFAULT VALUE"] = "元の値 / デフォルト値",
        ["ENABLE OVERRIDE"] = "上書きを有効化",
        ["DISABLE OVERRIDE"] = "上書きを無効化",
        ["OPEN LOCATION"] = "場所を開く",
        ["REVERT TO DEFAULT"] = "デフォルトに戻す",
        ["TABLE INSPECTOR"] = "テーブルインスペクター",
        ["VALUE INSPECTOR"] = "値インスペクター",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "値の型：テーブル（矢印で変更）",
        ["Single-click selects  |  Double-click opens"] = "シングルクリックで選択  |  ダブルクリックで開く",
        ["This table is empty."] = "このテーブルは空です。",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "リストから値またはテーブルを選択してください。\nシングルクリックでプレビュー、ダブルクリックで開きます。",
        ["This key will be removed (set to nil) when applied."] = "適用すると、このキーは削除され（nil に設定され）ます。",
        ["An empty Lua table will replace the current value."] = "現在の値は空の Lua テーブルに置き換えられます。",
        ["Click the value, type a number, then Apply."] = "値をクリックして数値を入力し、「適用」を押してください。",
        ["Click the value to edit its text."] = "値をクリックしてテキストを編集します。",
        ["BOOLEAN VALUE"] = "ブール値",
        ["TRUE  [ON]"] = "TRUE  [オン]",
        ["FALSE  [OFF]"] = "FALSE  [オフ]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "カラーミキサー  |  RGBA スライダー",
        ["RED"] = "赤",
        ["GREEN"] = "緑",
        ["BLUE"] = "青",
        ["ALPHA"] = "アルファ",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - 位置 / 座標",
        ["ROTATION - DEGREES"] = "回転 - 度",
        ["This native type cannot be constructed safely. Choose another value type above."] = "このネイティブ型は安全に生成できません。上の別の値型を選択してください。",
        ["APPLY"] = "適用",
        ["DOUBLE-CLICK TO OPEN"] = "ダブルクリックで開く",
        ["TweakData Browser Safety Mode"] = "TweakData Browser セーフモード",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "保存済みの TweakData 上書きが有効な状態で、前回のゲームセッションが予期せず終了しました。安全のため、すべての上書きを無効にしました。編集内容は保持されており、変更済み Tweak の一覧から個別に再有効化できます。",
        ["OK"] = "OK",
        ["TweakData Browser"] = "TweakData ブラウザー",
        ["NUMBER"] = "数値",
        ["STRING"] = "文字列",
        ["YAW"] = "ヨー",
        ["PITCH"] = "ピッチ",
        ["ROLL"] = "ロール",
        ["[OFF] "] = "[無効] ",
        ["TABLE - %s entries"] = "テーブル - %s 項目",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "ヨー %.1f   ピッチ %.1f   ロール %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "検索中... %s 件確認 / %s 件一致%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s / %s     ページ %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s / %s  |  ページ %s/%s",
        ["%s ENTRIES"] = "%s 項目",
        ["CHANGED TWEAKDATA LIST (%s)"] = "変更済み TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "元の型：%s",
        ["VALUE TYPE: %s"] = "値の型：%s",
        ["Enabled %s saved tweaks"] = "保存済み Tweak を %s 件有効化",
        ["Disabled %s saved tweaks"] = "保存済み Tweak を %s 件無効化",
        [" (%s skipped)"] = " (%s 件スキップ)",
        ["CHANGED TWEAKDATA LIST  |  "] = "変更済み TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "全体検索結果  |  ",
        [" (LIMIT REACHED)"] = " (上限に到達)",
    },
    ["schinese"] = {
        ["TWEAKDATA BROWSER 2.0"] = "TWEAKDATA 浏览器 2.0",
        ["Search all tweak_data..."] = "搜索全部 tweak_data...",
        ["Filter this table..."] = "筛选此表...",
        ["Type the selected value here..."] = "在此输入所选值...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "上 / 下  预览    ENTER  打开 / 编辑    左 / 右  翻页    ESC  取消 / 返回",
        ["ROOT"] = "根目录",
        ["UP"] = "上级",
        ["CHANGED TWEAKDATA LIST"] = "已更改的 TWEAKDATA",
        ["BACK [ESC]"] = "返回 [ESC]",
        ["PREV"] = "上一页",
        ["NEXT"] = "下一页",
        ["Search saved tweaks..."] = "搜索已保存的 tweak...",
        ["Auto-save enabled"] = "自动保存已启用",
        ["Save failed"] = "保存失败",
        ["Saved"] = "已保存",
        ["Type not saveable"] = "无法保存此类型",
        ["Enter a valid number"] = "请输入有效数字",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "表格用于浏览，不会被空表替换。请选择其他类型进行转换。",
        ["Cannot save: original value type cannot be restored safely"] = "无法保存：无法安全恢复原始值类型",
        ["This value cannot be serialized safely"] = "无法安全序列化此值",
        ["Value matches default; override removed"] = "值与默认值相同；已移除覆盖项",
        ["WARNING: VALUE TYPE CHANGE"] = "警告：更改值类型",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "将 %s 更改为 %s？\n这可能破坏游戏逻辑、菜单或存档数据。\n游戏可能崩溃。只有接受风险时才继续。",
        ["CONTINUE"] = "继续",
        ["CANCEL"] = "取消",
        ["Tweak path no longer exists"] = "Tweak 路径已不存在",
        ["Default value unavailable"] = "默认值不可用",
        ["Reverted to default"] = "已恢复默认值",
        ["Saved value could not be decoded"] = "无法解码已保存的值",
        ["Override enabled"] = "已启用覆盖项",
        ["Original value unavailable"] = "原始值不可用",
        ["Override disabled (kept in Saved Tweaks)"] = "已禁用覆盖项（保留在已更改 Tweak 列表中）",
        ["No saved tweaks"] = "没有已更改的 Tweak",
        ["DISABLE ALL OVERRIDES"] = "禁用全部覆盖项",
        ["ENABLE ALL OVERRIDES"] = "启用全部覆盖项",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "选择已更改的 Tweak，可查看、打开位置、禁用或恢复原始值。",
        ["DISABLED"] = "已禁用",
        ["ENABLED"] = "已启用",
        ["SAVED VALUE"] = "已保存的值",
        ["ORIGINAL / DEFAULT VALUE"] = "原始值 / 默认值",
        ["ENABLE OVERRIDE"] = "启用覆盖项",
        ["DISABLE OVERRIDE"] = "禁用覆盖项",
        ["OPEN LOCATION"] = "打开位置",
        ["REVERT TO DEFAULT"] = "恢复默认值",
        ["TABLE INSPECTOR"] = "表格检查器",
        ["VALUE INSPECTOR"] = "值检查器",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "值类型：表格（使用方向键更改）",
        ["Single-click selects  |  Double-click opens"] = "单击选择  |  双击打开",
        ["This table is empty."] = "此表为空。",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "从列表中选择一个值或表格。\n单击可预览表格；双击可打开表格。",
        ["This key will be removed (set to nil) when applied."] = "应用后此键将被删除（设为 nil）。",
        ["An empty Lua table will replace the current value."] = "当前值将被空 Lua 表替换。",
        ["Click the value, type a number, then Apply."] = "点击数值，输入数字，然后点击应用。",
        ["Click the value to edit its text."] = "点击该值以编辑文本。",
        ["BOOLEAN VALUE"] = "布尔值",
        ["TRUE  [ON]"] = "TRUE  [开]",
        ["FALSE  [OFF]"] = "FALSE  [关]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "颜色混合器  |  RGBA 滑块",
        ["RED"] = "红色",
        ["GREEN"] = "绿色",
        ["BLUE"] = "蓝色",
        ["ALPHA"] = "透明度",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - 位置 / 坐标",
        ["ROTATION - DEGREES"] = "旋转 - 度",
        ["This native type cannot be constructed safely. Choose another value type above."] = "无法安全构造此原生类型。请在上方选择其他值类型。",
        ["APPLY"] = "应用",
        ["DOUBLE-CLICK TO OPEN"] = "双击打开",
        ["TweakData Browser Safety Mode"] = "TweakData Browser 安全模式",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "上一次游戏在启用已保存的 TweakData 覆盖项时意外结束。为安全起见，所有覆盖项均已禁用。你的修改已保留，可在已更改的 Tweak 列表中逐项重新启用。",
        ["OK"] = "确定",
        ["TweakData Browser"] = "TweakData 浏览器",
        ["NUMBER"] = "数字",
        ["STRING"] = "字符串",
        ["YAW"] = "偏航",
        ["PITCH"] = "俯仰",
        ["ROLL"] = "翻滚",
        ["[OFF] "] = "[禁用] ",
        ["TABLE - %s entries"] = "表格 - %s 个条目",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "偏航 %.1f   俯仰 %.1f   翻滚 %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "搜索中... 已扫描 %s / 匹配 %s%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s / %s     第 %s / %s 页",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s / %s  |  第 %s/%s 页",
        ["%s ENTRIES"] = "%s 个条目",
        ["CHANGED TWEAKDATA LIST (%s)"] = "已更改 TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "原始类型：%s",
        ["VALUE TYPE: %s"] = "值类型：%s",
        ["Enabled %s saved tweaks"] = "已启用 %s 个已保存的 Tweak",
        ["Disabled %s saved tweaks"] = "已禁用 %s 个已保存的 Tweak",
        [" (%s skipped)"] = "（跳过 %s 项）",
        ["CHANGED TWEAKDATA LIST  |  "] = "已更改 TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "全局搜索结果  |  ",
        [" (LIMIT REACHED)"] = "（已达到上限）",
    },
    ["latam"] = {
        ["TWEAKDATA BROWSER 2.0"] = "NAVEGADOR TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Buscar en toda tweak_data...",
        ["Filter this table..."] = "Filtrar esta tabla...",
        ["Type the selected value here..."] = "Escribe aquí el valor seleccionado...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "ARRIBA / ABAJO  VISTA PREVIA    ENTER  ABRIR / EDITAR    IZQUIERDA / DERECHA  PÁGINA    ESC  CANCELAR / VOLVER",
        ["ROOT"] = "RAÍZ",
        ["UP"] = "SUBIR",
        ["CHANGED TWEAKDATA LIST"] = "TWEAKDATA MODIFICADOS",
        ["BACK [ESC]"] = "VOLVER [ESC]",
        ["PREV"] = "ANT.",
        ["NEXT"] = "SIG.",
        ["Search saved tweaks..."] = "Buscar tweaks guardados...",
        ["Auto-save enabled"] = "Guardado automático activado",
        ["Save failed"] = "Error al guardar",
        ["Saved"] = "Guardado",
        ["Type not saveable"] = "Este tipo no se puede guardar",
        ["Enter a valid number"] = "Ingresa un número válido",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Las tablas se exploran; no se reemplazan por una tabla vacía. Elige otro tipo para convertirla.",
        ["Cannot save: original value type cannot be restored safely"] = "No se puede guardar: el tipo de valor original no se puede restaurar de forma segura",
        ["This value cannot be serialized safely"] = "Este valor no se puede serializar de forma segura",
        ["Value matches default; override removed"] = "El valor coincide con el predeterminado; cambio eliminado",
        ["WARNING: VALUE TYPE CHANGE"] = "ADVERTENCIA: CAMBIO DEL TIPO DE VALOR",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "¿Cambiar %s por %s?\nEsto puede romper la lógica del juego, los menús o los datos guardados.\nEl juego podría cerrarse. Continúa solo si aceptas el riesgo.",
        ["CONTINUE"] = "CONTINUAR",
        ["CANCEL"] = "CANCELAR",
        ["Tweak path no longer exists"] = "La ruta del tweak ya no existe",
        ["Default value unavailable"] = "Valor predeterminado no disponible",
        ["Reverted to default"] = "Restaurado el valor predeterminado",
        ["Saved value could not be decoded"] = "No se pudo decodificar el valor guardado",
        ["Override enabled"] = "Cambio activado",
        ["Original value unavailable"] = "Valor original no disponible",
        ["Override disabled (kept in Saved Tweaks)"] = "Cambio desactivado (se conserva en los tweaks guardados)",
        ["No saved tweaks"] = "No hay tweaks guardados",
        ["DISABLE ALL OVERRIDES"] = "DESACTIVAR TODOS LOS CAMBIOS",
        ["ENABLE ALL OVERRIDES"] = "ACTIVAR TODOS LOS CAMBIOS",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Selecciona un tweak modificado para inspeccionarlo, abrir su ubicación, desactivarlo o restaurar su valor original.",
        ["DISABLED"] = "DESACTIVADO",
        ["ENABLED"] = "ACTIVADO",
        ["SAVED VALUE"] = "VALOR GUARDADO",
        ["ORIGINAL / DEFAULT VALUE"] = "VALOR ORIGINAL / PREDETERMINADO",
        ["ENABLE OVERRIDE"] = "ACTIVAR CAMBIO",
        ["DISABLE OVERRIDE"] = "DESACTIVAR CAMBIO",
        ["OPEN LOCATION"] = "ABRIR UBICACIÓN",
        ["REVERT TO DEFAULT"] = "RESTAURAR PREDETERMINADO",
        ["TABLE INSPECTOR"] = "INSPECTOR DE TABLAS",
        ["VALUE INSPECTOR"] = "INSPECTOR DE VALORES",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "TIPO DE VALOR: TABLA  (USA LAS FLECHAS)",
        ["Single-click selects  |  Double-click opens"] = "Un clic selecciona  |  Doble clic abre",
        ["This table is empty."] = "Esta tabla está vacía.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Selecciona un valor o una tabla de la lista.\nUn clic muestra una vista previa; dos clics abren la tabla.",
        ["This key will be removed (set to nil) when applied."] = "Esta clave se eliminará (se establecerá en nil) al aplicar.",
        ["An empty Lua table will replace the current value."] = "Una tabla Lua vacía reemplazará el valor actual.",
        ["Click the value, type a number, then Apply."] = "Haz clic en el valor, escribe un número y pulsa Aplicar.",
        ["Click the value to edit its text."] = "Haz clic en el valor para editar el texto.",
        ["BOOLEAN VALUE"] = "VALOR BOOLEANO",
        ["TRUE  [ON]"] = "VERDADERO  [ACTIVO]",
        ["FALSE  [OFF]"] = "FALSO  [INACTIVO]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "MEZCLADOR DE COLOR  |  DESLIZADORES RGBA",
        ["RED"] = "ROJO",
        ["GREEN"] = "VERDE",
        ["BLUE"] = "AZUL",
        ["ALPHA"] = "ALFA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSICIÓN / COORDENADAS",
        ["ROTATION - DEGREES"] = "ROTACIÓN - GRADOS",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Este tipo nativo no se puede construir de forma segura. Elige otro tipo arriba.",
        ["APPLY"] = "APLICAR",
        ["DOUBLE-CLICK TO OPEN"] = "DOBLE CLIC PARA ABRIR",
        ["TweakData Browser Safety Mode"] = "Modo seguro de TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "La sesión anterior terminó inesperadamente mientras había cambios de TweakData activados. Como medida de seguridad, todos los cambios se han DESACTIVADO. Tus ediciones se conservaron y puedes volver a activarlas individualmente en la lista de tweaks modificados.",
        ["OK"] = "ACEPTAR",
        ["TweakData Browser"] = "Navegador TweakData",
        ["NUMBER"] = "NÚMERO",
        ["STRING"] = "TEXTO",
        ["YAW"] = "GUIÑADA",
        ["PITCH"] = "CABECEO",
        ["ROLL"] = "ALABEO",
        ["[OFF] "] = "[OFF] ",
        ["TABLE - %s entries"] = "TABLA - %s entradas",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Guiñada %.1f   Cabeceo %.1f   Alabeo %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "BUSCANDO... %s EXAMINADOS / %s COINCIDENCIAS%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s de %s     PÁGINA %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s DE %s  |  PÁGINA %s/%s",
        ["%s ENTRIES"] = "%s ENTRADAS",
        ["CHANGED TWEAKDATA LIST (%s)"] = "TWEAKDATA MODIFICADOS (%s)",
        ["ORIGINAL: %s"] = "ORIGINAL: %s",
        ["VALUE TYPE: %s"] = "TIPO DE VALOR: %s",
        ["Enabled %s saved tweaks"] = "Se activaron %s tweaks guardados",
        ["Disabled %s saved tweaks"] = "Se desactivaron %s tweaks guardados",
        [" (%s skipped)"] = " (%s omitidos)",
        ["CHANGED TWEAKDATA LIST  |  "] = "TWEAKDATA MODIFICADOS  |  ",
        ["GLOBAL RESULTS  |  "] = "RESULTADOS GLOBALES  |  ",
        [" (LIMIT REACHED)"] = " (LÍMITE ALCANZADO)",
    },
    ["ko"] = {
        ["TWEAKDATA BROWSER 2.0"] = "TWEAKDATA 브라우저 2.0",
        ["Search all tweak_data..."] = "전체 tweak_data 검색...",
        ["Filter this table..."] = "이 테이블 필터링...",
        ["Type the selected value here..."] = "선택한 값을 여기에 입력...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "위 / 아래  미리 보기    ENTER  열기 / 편집    왼쪽 / 오른쪽  페이지    ESC  취소 / 뒤로",
        ["ROOT"] = "루트",
        ["UP"] = "위로",
        ["CHANGED TWEAKDATA LIST"] = "변경된 TWEAKDATA",
        ["BACK [ESC]"] = "뒤로 [ESC]",
        ["PREV"] = "이전",
        ["NEXT"] = "다음",
        ["Search saved tweaks..."] = "저장된 트윅 검색...",
        ["Auto-save enabled"] = "자동 저장 활성화됨",
        ["Save failed"] = "저장 실패",
        ["Saved"] = "저장됨",
        ["Type not saveable"] = "이 유형은 저장할 수 없습니다",
        ["Enter a valid number"] = "올바른 숫자를 입력하세요",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "테이블은 탐색용이며 빈 테이블로 대체되지 않습니다. 변환하려면 다른 유형을 선택하세요.",
        ["Cannot save: original value type cannot be restored safely"] = "저장할 수 없음: 원래 값 유형을 안전하게 복원할 수 없습니다",
        ["This value cannot be serialized safely"] = "이 값을 안전하게 직렬화할 수 없습니다",
        ["Value matches default; override removed"] = "기본값과 일치하여 오버라이드가 제거됨",
        ["WARNING: VALUE TYPE CHANGE"] = "경고: 값 유형 변경",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "%s을(를) %s(으)로 변경할까요?\n게임 로직, 메뉴 또는 저장 데이터가 손상될 수 있습니다.\n게임이 충돌할 수 있습니다. 위험을 감수할 경우에만 계속하세요.",
        ["CONTINUE"] = "계속",
        ["CANCEL"] = "취소",
        ["Tweak path no longer exists"] = "트윅 경로가 더 이상 존재하지 않습니다",
        ["Default value unavailable"] = "기본값을 사용할 수 없습니다",
        ["Reverted to default"] = "기본값으로 복원됨",
        ["Saved value could not be decoded"] = "저장된 값을 디코딩할 수 없습니다",
        ["Override enabled"] = "오버라이드 활성화됨",
        ["Original value unavailable"] = "원래 값을 사용할 수 없습니다",
        ["Override disabled (kept in Saved Tweaks)"] = "오버라이드 비활성화됨(저장된 트윅에 유지)",
        ["No saved tweaks"] = "저장된 트윅이 없습니다",
        ["DISABLE ALL OVERRIDES"] = "모든 오버라이드 비활성화",
        ["ENABLE ALL OVERRIDES"] = "모든 오버라이드 활성화",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "변경된 트윅을 선택하여 확인하고 위치를 열거나 비활성화 또는 원래 값으로 복원하세요.",
        ["DISABLED"] = "비활성화",
        ["ENABLED"] = "활성화",
        ["SAVED VALUE"] = "저장된 값",
        ["ORIGINAL / DEFAULT VALUE"] = "원래 값 / 기본값",
        ["ENABLE OVERRIDE"] = "오버라이드 활성화",
        ["DISABLE OVERRIDE"] = "오버라이드 비활성화",
        ["OPEN LOCATION"] = "위치 열기",
        ["REVERT TO DEFAULT"] = "기본값으로 되돌리기",
        ["TABLE INSPECTOR"] = "테이블 검사기",
        ["VALUE INSPECTOR"] = "값 검사기",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "값 유형: 테이블 (방향키로 변경)",
        ["Single-click selects  |  Double-click opens"] = "한 번 클릭하여 선택  |  두 번 클릭하여 열기",
        ["This table is empty."] = "이 테이블은 비어 있습니다.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "목록에서 값 또는 테이블을 선택하세요.\n한 번 클릭하면 미리 보기, 두 번 클릭하면 테이블이 열립니다.",
        ["This key will be removed (set to nil) when applied."] = "적용하면 이 키가 제거됩니다(nil로 설정).",
        ["An empty Lua table will replace the current value."] = "현재 값이 빈 Lua 테이블로 대체됩니다.",
        ["Click the value, type a number, then Apply."] = "값을 클릭하고 숫자를 입력한 다음 적용을 누르세요.",
        ["Click the value to edit its text."] = "값을 클릭하여 텍스트를 편집하세요.",
        ["BOOLEAN VALUE"] = "불리언 값",
        ["TRUE  [ON]"] = "TRUE  [켜짐]",
        ["FALSE  [OFF]"] = "FALSE  [꺼짐]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "색상 믹서  |  RGBA 슬라이더",
        ["RED"] = "빨강",
        ["GREEN"] = "초록",
        ["BLUE"] = "파랑",
        ["ALPHA"] = "알파",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - 위치 / 좌표",
        ["ROTATION - DEGREES"] = "회전 - 도",
        ["This native type cannot be constructed safely. Choose another value type above."] = "이 네이티브 유형은 안전하게 만들 수 없습니다. 위에서 다른 값 유형을 선택하세요.",
        ["APPLY"] = "적용",
        ["DOUBLE-CLICK TO OPEN"] = "두 번 클릭하여 열기",
        ["TweakData Browser Safety Mode"] = "TweakData Browser 안전 모드",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "저장된 TweakData 오버라이드가 활성화된 상태에서 이전 게임 세션이 예기치 않게 종료되었습니다. 안전을 위해 모든 오버라이드를 비활성화했습니다. 편집 내용은 유지되며 변경된 트윅 목록에서 개별적으로 다시 활성화할 수 있습니다.",
        ["OK"] = "확인",
        ["TweakData Browser"] = "TweakData 브라우저",
        ["NUMBER"] = "숫자",
        ["STRING"] = "문자열",
        ["YAW"] = "요",
        ["PITCH"] = "피치",
        ["ROLL"] = "롤",
        ["[OFF] "] = "[꺼짐] ",
        ["TABLE - %s entries"] = "테이블 - %s개 항목",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "요 %.1f   피치 %.1f   롤 %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "검색 중... %s개 검사 / %s개 일치%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s / %s     페이지 %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s / %s  |  페이지 %s/%s",
        ["%s ENTRIES"] = "%s개 항목",
        ["CHANGED TWEAKDATA LIST (%s)"] = "변경된 TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "원래 유형: %s",
        ["VALUE TYPE: %s"] = "값 유형: %s",
        ["Enabled %s saved tweaks"] = "저장된 트윅 %s개 활성화됨",
        ["Disabled %s saved tweaks"] = "저장된 트윅 %s개 비활성화됨",
        [" (%s skipped)"] = " (%s개 건너뜀)",
        ["CHANGED TWEAKDATA LIST  |  "] = "변경된 TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "전체 검색 결과  |  ",
        [" (LIMIT REACHED)"] = " (제한 도달)",
    },
    ["pl"] = {
        ["TWEAKDATA BROWSER 2.0"] = "PRZEGLĄDARKA TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Szukaj w całym tweak_data...",
        ["Filter this table..."] = "Filtruj tę tabelę...",
        ["Type the selected value here..."] = "Wpisz tutaj wybraną wartość...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "GÓRA / DÓŁ  PODGLĄD    ENTER  OTWÓRZ / EDYTUJ    LEWO / PRAWO  STRONA    ESC  ANULUJ / WSTECZ",
        ["ROOT"] = "KORZEŃ",
        ["UP"] = "W GÓRĘ",
        ["CHANGED TWEAKDATA LIST"] = "ZMIENIONE TWEAKDATA",
        ["BACK [ESC]"] = "WSTECZ [ESC]",
        ["PREV"] = "POPRZ.",
        ["NEXT"] = "NAST.",
        ["Search saved tweaks..."] = "Szukaj zapisanych tweaków...",
        ["Auto-save enabled"] = "Autozapis włączony",
        ["Save failed"] = "Zapis nie powiódł się",
        ["Saved"] = "Zapisano",
        ["Type not saveable"] = "Nie można zapisać tego typu",
        ["Enter a valid number"] = "Wpisz prawidłową liczbę",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Tabele służą do przeglądania i nie są zastępowane pustą tabelą. Aby zmienić typ, wybierz inny.",
        ["Cannot save: original value type cannot be restored safely"] = "Nie można zapisać: nie da się bezpiecznie przywrócić pierwotnego typu wartości",
        ["This value cannot be serialized safely"] = "Tej wartości nie można bezpiecznie serializować",
        ["Value matches default; override removed"] = "Wartość zgodna z domyślną; nadpisanie usunięto",
        ["WARNING: VALUE TYPE CHANGE"] = "OSTRZEŻENIE: ZMIANA TYPU WARTOŚCI",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "Zmienić %s na %s?\nMoże to uszkodzić logikę gry, menu lub zapisane dane.\nGra może się zawiesić. Kontynuuj tylko, jeśli akceptujesz ryzyko.",
        ["CONTINUE"] = "KONTYNUUJ",
        ["CANCEL"] = "ANULUJ",
        ["Tweak path no longer exists"] = "Ścieżka tweak już nie istnieje",
        ["Default value unavailable"] = "Wartość domyślna niedostępna",
        ["Reverted to default"] = "Przywrócono wartość domyślną",
        ["Saved value could not be decoded"] = "Nie można odkodować zapisanej wartości",
        ["Override enabled"] = "Nadpisanie włączone",
        ["Original value unavailable"] = "Pierwotna wartość niedostępna",
        ["Override disabled (kept in Saved Tweaks)"] = "Nadpisanie wyłączone (pozostawiono na liście zapisanych tweaków)",
        ["No saved tweaks"] = "Brak zapisanych tweaków",
        ["DISABLE ALL OVERRIDES"] = "WYŁĄCZ WSZYSTKIE NADPISANIA",
        ["ENABLE ALL OVERRIDES"] = "WŁĄCZ WSZYSTKIE NADPISANIA",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Wybierz zmieniony tweak, aby go sprawdzić, otworzyć jego lokalizację, wyłączyć lub przywrócić pierwotną wartość.",
        ["DISABLED"] = "WYŁĄCZONE",
        ["ENABLED"] = "WŁĄCZONE",
        ["SAVED VALUE"] = "ZAPISANA WARTOŚĆ",
        ["ORIGINAL / DEFAULT VALUE"] = "PIERWOTNA / DOMYŚLNA WARTOŚĆ",
        ["ENABLE OVERRIDE"] = "WŁĄCZ NADPISANIE",
        ["DISABLE OVERRIDE"] = "WYŁĄCZ NADPISANIE",
        ["OPEN LOCATION"] = "OTWÓRZ LOKALIZACJĘ",
        ["REVERT TO DEFAULT"] = "PRZYWRÓĆ DOMYŚLNE",
        ["TABLE INSPECTOR"] = "INSPEKTOR TABELI",
        ["VALUE INSPECTOR"] = "INSPEKTOR WARTOŚCI",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "TYP WARTOŚCI: TABELA  (ZMIANA STRZAŁKAMI)",
        ["Single-click selects  |  Double-click opens"] = "Kliknięcie wybiera  |  Dwuklik otwiera",
        ["This table is empty."] = "Ta tabela jest pusta.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Wybierz wartość lub tabelę z listy.\nKliknięcie pokazuje podgląd, dwuklik otwiera tabelę.",
        ["This key will be removed (set to nil) when applied."] = "Ten klucz zostanie usunięty (ustawiony na nil) po zastosowaniu.",
        ["An empty Lua table will replace the current value."] = "Pusta tabela Lua zastąpi bieżącą wartość.",
        ["Click the value, type a number, then Apply."] = "Kliknij wartość, wpisz liczbę, a następnie wybierz Zastosuj.",
        ["Click the value to edit its text."] = "Kliknij wartość, aby edytować tekst.",
        ["BOOLEAN VALUE"] = "WARTOŚĆ LOGICZNA",
        ["TRUE  [ON]"] = "PRAWDA  [WŁ.]",
        ["FALSE  [OFF]"] = "FAŁSZ  [WYŁ.]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "MIKSER KOLORÓW  |  SUWAKI RGBA",
        ["RED"] = "CZERWONY",
        ["GREEN"] = "ZIELONY",
        ["BLUE"] = "NIEBIESKI",
        ["ALPHA"] = "ALFA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POZYCJA / WSPÓŁRZĘDNE",
        ["ROTATION - DEGREES"] = "OBRÓT - STOPNIE",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Tego typu natywnego nie można bezpiecznie utworzyć. Wybierz inny typ wartości powyżej.",
        ["APPLY"] = "ZASTOSUJ",
        ["DOUBLE-CLICK TO OPEN"] = "DWUKLIK, ABY OTWORZYĆ",
        ["TweakData Browser Safety Mode"] = "Tryb bezpieczny TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "Poprzednia sesja gry zakończyła się nieoczekiwanie, gdy zapisane nadpisania TweakData były włączone. Ze względów bezpieczeństwa wszystkie nadpisania zostały WYŁĄCZONE. Zmiany zachowano i można je ponownie włączać pojedynczo na liście zmienionych tweaków.",
        ["OK"] = "OK",
        ["TweakData Browser"] = "Przeglądarka TweakData",
        ["NUMBER"] = "LICZBA",
        ["STRING"] = "TEKST",
        ["YAW"] = "YAW",
        ["PITCH"] = "PITCH",
        ["ROLL"] = "ROLL",
        ["[OFF] "] = "[WYŁ.] ",
        ["TABLE - %s entries"] = "TABELA - %s wpisów",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Yaw %.1f   Pitch %.1f   Roll %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "SZUKANIE... SPRAWDZONO %s / WYNIKÓW %s%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s z %s     STRONA %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s Z %s  |  STRONA %s/%s",
        ["%s ENTRIES"] = "%s WPISÓW",
        ["CHANGED TWEAKDATA LIST (%s)"] = "ZMIENIONE TWEAKDATA (%s)",
        ["ORIGINAL: %s"] = "PIERWOTNY: %s",
        ["VALUE TYPE: %s"] = "TYP WARTOŚCI: %s",
        ["Enabled %s saved tweaks"] = "Włączono %s zapisanych tweaków",
        ["Disabled %s saved tweaks"] = "Wyłączono %s zapisanych tweaków",
        [" (%s skipped)"] = " (pominięto: %s)",
        ["CHANGED TWEAKDATA LIST  |  "] = "ZMIENIONE TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "WYNIKI GLOBALNE  |  ",
        [" (LIMIT REACHED)"] = " (OSIĄGNIĘTO LIMIT)",
    },
    ["pt"] = {
        ["TWEAKDATA BROWSER 2.0"] = "NAVEGADOR TWEAKDATA 2.0",
        ["Search all tweak_data..."] = "Pesquisar em todo o tweak_data...",
        ["Filter this table..."] = "Filtrar esta tabela...",
        ["Type the selected value here..."] = "Digite o valor selecionado aqui...",
        ["UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK"] = "CIMA / BAIXO  PRÉVIA    ENTER  ABRIR / EDITAR    ESQUERDA / DIREITA  PÁGINA    ESC  CANCELAR / VOLTAR",
        ["ROOT"] = "RAIZ",
        ["UP"] = "SUBIR",
        ["CHANGED TWEAKDATA LIST"] = "TWEAKDATA ALTERADOS",
        ["BACK [ESC]"] = "VOLTAR [ESC]",
        ["PREV"] = "ANT.",
        ["NEXT"] = "PRÓX.",
        ["Search saved tweaks..."] = "Pesquisar tweaks salvos...",
        ["Auto-save enabled"] = "Salvamento automático ativado",
        ["Save failed"] = "Falha ao salvar",
        ["Saved"] = "Salvo",
        ["Type not saveable"] = "Este tipo não pode ser salvo",
        ["Enter a valid number"] = "Digite um número válido",
        ["Tables are browsed, not replaced with a new empty table. Choose another type to convert it."] = "Tabelas são para navegação, não são substituídas por uma tabela vazia. Escolha outro tipo para converter.",
        ["Cannot save: original value type cannot be restored safely"] = "Não é possível salvar: o tipo original do valor não pode ser restaurado com segurança",
        ["This value cannot be serialized safely"] = "Este valor não pode ser serializado com segurança",
        ["Value matches default; override removed"] = "O valor corresponde ao padrão; substituição removida",
        ["WARNING: VALUE TYPE CHANGE"] = "AVISO: ALTERAÇÃO DO TIPO DE VALOR",
        ["Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."] = "Alterar %s para %s?\nIsso pode danificar a lógica do jogo, menus ou dados salvos.\nO jogo pode travar. Continue apenas se aceitar o risco.",
        ["CONTINUE"] = "CONTINUAR",
        ["CANCEL"] = "CANCELAR",
        ["Tweak path no longer exists"] = "O caminho do tweak não existe mais",
        ["Default value unavailable"] = "Valor padrão indisponível",
        ["Reverted to default"] = "Restaurado para o padrão",
        ["Saved value could not be decoded"] = "Não foi possível decodificar o valor salvo",
        ["Override enabled"] = "Substituição ativada",
        ["Original value unavailable"] = "Valor original indisponível",
        ["Override disabled (kept in Saved Tweaks)"] = "Substituição desativada (mantida nos tweaks salvos)",
        ["No saved tweaks"] = "Nenhum tweak salvo",
        ["DISABLE ALL OVERRIDES"] = "DESATIVAR TODAS AS SUBSTITUIÇÕES",
        ["ENABLE ALL OVERRIDES"] = "ATIVAR TODAS AS SUBSTITUIÇÕES",
        ["Select a changed tweak to inspect it, open its location, disable it or restore its original value."] = "Selecione um tweak alterado para inspecionar, abrir sua localização, desativar ou restaurar o valor original.",
        ["DISABLED"] = "DESATIVADO",
        ["ENABLED"] = "ATIVADO",
        ["SAVED VALUE"] = "VALOR SALVO",
        ["ORIGINAL / DEFAULT VALUE"] = "VALOR ORIGINAL / PADRÃO",
        ["ENABLE OVERRIDE"] = "ATIVAR SUBSTITUIÇÃO",
        ["DISABLE OVERRIDE"] = "DESATIVAR SUBSTITUIÇÃO",
        ["OPEN LOCATION"] = "ABRIR LOCALIZAÇÃO",
        ["REVERT TO DEFAULT"] = "RESTAURAR PADRÃO",
        ["TABLE INSPECTOR"] = "INSPETOR DE TABELA",
        ["VALUE INSPECTOR"] = "INSPETOR DE VALORES",
        ["VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)"] = "TIPO DE VALOR: TABELA  (USE AS SETAS)",
        ["Single-click selects  |  Double-click opens"] = "Clique seleciona  |  Duplo clique abre",
        ["This table is empty."] = "Esta tabela está vazia.",
        ["Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it."] = "Selecione um valor ou tabela na lista.\nUm clique mostra a prévia; dois cliques abrem a tabela.",
        ["This key will be removed (set to nil) when applied."] = "Esta chave será removida (definida como nil) ao aplicar.",
        ["An empty Lua table will replace the current value."] = "Uma tabela Lua vazia substituirá o valor atual.",
        ["Click the value, type a number, then Apply."] = "Clique no valor, digite um número e pressione Aplicar.",
        ["Click the value to edit its text."] = "Clique no valor para editar o texto.",
        ["BOOLEAN VALUE"] = "VALOR BOOLEANO",
        ["TRUE  [ON]"] = "VERDADEIRO  [LIGADO]",
        ["FALSE  [OFF]"] = "FALSO  [DESLIGADO]",
        ["COLOR MIXER  |  RGBA SLIDERS"] = "MISTURADOR DE CORES  |  CONTROLES RGBA",
        ["RED"] = "VERMELHO",
        ["GREEN"] = "VERDE",
        ["BLUE"] = "AZUL",
        ["ALPHA"] = "ALFA",
        ["VECTOR3 - POSITION / COORDINATES"] = "VECTOR3 - POSIÇÃO / COORDENADAS",
        ["ROTATION - DEGREES"] = "ROTAÇÃO - GRAUS",
        ["This native type cannot be constructed safely. Choose another value type above."] = "Este tipo nativo não pode ser criado com segurança. Escolha outro tipo de valor acima.",
        ["APPLY"] = "APLICAR",
        ["DOUBLE-CLICK TO OPEN"] = "DUPLO CLIQUE PARA ABRIR",
        ["TweakData Browser Safety Mode"] = "Modo de segurança do TweakData Browser",
        ["The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."] = "A sessão anterior do jogo terminou inesperadamente enquanto as substituições de TweakData estavam ativadas. Como medida de segurança, todas foram DESATIVADAS. Suas alterações foram mantidas e podem ser reativadas individualmente na lista de tweaks alterados.",
        ["OK"] = "OK",
        ["TweakData Browser"] = "Navegador TweakData",
        ["NUMBER"] = "NÚMERO",
        ["STRING"] = "TEXTO",
        ["YAW"] = "GUINADA",
        ["PITCH"] = "ARFAGEM",
        ["ROLL"] = "ROLAGEM",
        ["[OFF] "] = "[OFF] ",
        ["TABLE - %s entries"] = "TABELA - %s entradas",
        ["RGBA  %.2f  %.2f  %.2f  %.2f"] = "RGBA  %.2f  %.2f  %.2f  %.2f",
        ["X %.2f   Y %.2f   Z %.2f"] = "X %.2f   Y %.2f   Z %.2f",
        ["Yaw %.1f   Pitch %.1f   Roll %.1f"] = "Guinada %.1f   Arfagem %.1f   Rolagem %.1f",
        ["SEARCHING... %s SCANNED / %s MATCHES%s"] = "PESQUISANDO... %s VERIFICADOS / %s RESULTADOS%s",
        ["%s-%s of %s     PAGE %s / %s"] = "%s-%s de %s     PÁGINA %s / %s",
        ["%s-%s OF %s  |  PAGE %s/%s"] = "%s-%s DE %s  |  PÁGINA %s/%s",
        ["%s ENTRIES"] = "%s ENTRADAS",
        ["CHANGED TWEAKDATA LIST (%s)"] = "TWEAKDATA ALTERADOS (%s)",
        ["ORIGINAL: %s"] = "ORIGINAL: %s",
        ["VALUE TYPE: %s"] = "TIPO DE VALOR: %s",
        ["Enabled %s saved tweaks"] = "Включено сохранённых твиков: %s",
        ["Disabled %s saved tweaks"] = "Отключено сохранённых твиков: %s",
        [" (%s skipped)"] = " (пропущено: %s)",
        ["CHANGED TWEAKDATA LIST  |  "] = "ИЗМЕНЁННЫЕ TWEAKDATA  |  ",
        ["GLOBAL RESULTS  |  "] = "ГЛОБАЛЬНЫЕ РЕЗУЛЬТАТЫ  |  ",
        [" (LIMIT REACHED)"] = " (ДОСТИГНУТ ЛИМИТ)",
    },
}

local TDB_LOCALE_LOADED = type(TDB_LOCALE_DATA) == "table"
local TDB_STRINGS = TDB_LOCALE_DATA[TDB_LANGUAGE] or {}
if TDB_LANGUAGE ~= "english" and next(TDB_STRINGS) == nil then
    if log then
        pcall(log, "[TweakData Browser] No embedded localization dictionary for '" .. tostring(TDB_LANGUAGE) .. "'; using English fallback.")
    end
    TDB_LANGUAGE = "english"
end

if log then
    local locale_count = 0
    for _ in pairs(TDB_STRINGS) do locale_count = locale_count + 1 end

    -- Older Diesel Idstring objects expose :key(), but may not implement :s().
    -- Reuse the primitive key captured by the language detector; never call :s().
    local engine_language_names = {
        de = "german", fr = "french", it = "italian", es = "spanish",
        nl = "dutch", ru = "russian", ja = "japanese", schinese = "schinese",
        latam = "latam", ko = "korean", pl = "polish", pt = "portuguese",
        english = "english"
    }
    local engine_language = engine_language_names[TDB_LANGUAGE] or "unsupported-or-unknown"
    local engine_key = "unknown"
    if type(TDB_ENGINE_LANGUAGE_KEY) == "number" or type(TDB_ENGINE_LANGUAGE_KEY) == "string" then
        engine_key = tostring(TDB_ENGINE_LANGUAGE_KEY)
    elseif TDB_ENGINE_LANGUAGE_KEY ~= nil then
        engine_key = "available"
    end
    pcall(log, "[TweakData Browser] Localization: source=embedded-russian-fix, engine_language=" .. engine_language .. ", engine_key=" .. engine_key .. ", language=" .. TDB_LANGUAGE .. ", entries=" .. tostring(locale_count) .. ", loaded=" .. tostring(TDB_LOCALE_LOADED))
end
local function tdb_tr(value)
    if type(value) ~= "string" then return value end
    local translated = TDB_STRINGS[value]
    if translated then return translated end

    -- Translate composed status fragments while leaving the tweak's type/path literal.
    local type_name, state = value:match("^(.-)  |  (DISABLED)$")
    if not state then type_name, state = value:match("^(.-)  |  (ENABLED)$") end
    if state then
        return type_name .. "  |  " .. (TDB_STRINGS[state] or state)
    end
    local off_prefix = "[OFF] "
    if value:sub(1, #off_prefix) == off_prefix then
        return (TDB_STRINGS[off_prefix] or off_prefix) .. value:sub(#off_prefix + 1)
    end
    return value
end
local function tdb_format(format_key, ...)
    return string.format(tdb_tr(format_key), ...)
end

Hooks:Add("LocalizationManagerPostInit", "TweakDataBrowser_Localization", function(loc)
    local title = tdb_tr("TweakData Browser")
    if loc and loc.add_localized_strings then
        loc:add_localized_strings({ menu_tweakdata_browser = title })
    elseif LocalizationManager and LocalizationManager.add_localized_strings then
        LocalizationManager:add_localized_strings({ menu_tweakdata_browser = title })
    end
end)

TweakdataListGui = TweakdataListGui or class(MenuGuiComponentGeneric)

local ROW_HEIGHT = 30
local SAVE_FILE = (SavePath or "") .. "TweakData-Browser.json"
local SAVED_CHANGES_CACHE = nil
-- The save file contains exactly one safety value. It is checked and armed
-- only when the Press Any Key title screen is entered, then remains true until
-- a clean game exit. ReLua must not run the startup check again.
local SAVED_SAFETY_STATE = false
local RECOVERY_NOTICE_PENDING = rawget(_G, "__TDB_RECOVERY_NOTICE_PENDING") == true
local LEFT_MOUSE = Idstring("0")
local KEY_ENTER = Idstring("enter")
local KEY_NUM_ENTER = Idstring("num enter")
local KEY_ESCAPE = Idstring("esc")
local KEY_UP = Idstring("up")
local KEY_DOWN = Idstring("down")
local KEY_LEFT = Idstring("left")
local KEY_RIGHT = Idstring("right")
local install_menu_input_back_hook
local NIL_VALUE = {}
local VALUE_TYPES = { "nil", "number", "string", "boolean", "Color", "Vector3", "Rotation", "table" }
local GLOBAL_SEARCH_BUDGET = 180
local GLOBAL_SEARCH_MAX_SCAN = 100000
local GLOBAL_SEARCH_MAX_RESULTS = 5000
local GLOBAL_SEARCH_MAX_DEPTH = 16
local PALETTE = {
    { "White", 1, 1, 1 }, { "Black", 0.04, 0.04, 0.04 },
    { "Red", 0.90, 0.12, 0.12 }, { "Orange", 1, 0.42, 0.08 },
    { "Yellow", 1, 0.82, 0.12 }, { "Green", 0.18, 0.78, 0.30 },
    { "Mint", 0.12, 0.82, 0.68 }, { "Cyan", 0.10, 0.72, 0.92 },
    { "Blue", 0.18, 0.40, 0.95 }, { "Purple", 0.54, 0.28, 0.88 },
    { "Pink", 0.95, 0.28, 0.62 }, { "Grey", 0.48, 0.51, 0.56 }
}

local UI = {
    background = Color("111720"),
    panel = Color("1A2430"),
    panel_alt = Color("202D3A"),
    border = Color("354657"),
    accent = Color("40C7B5"),
    text = Color("E7EDF3"),
    muted = Color("91A2B4"),
    warning = Color("E4B65B"),
    red = Color("D66B70"),
    green = Color("62C98A"),
    blue = Color("70BCE5")
}

-- The browser UI uses fixed styling and never reads TweakData values for its
-- own font, size, colours or layout. It only reads TweakData as the data being browsed.
local UI_FONT = "fonts/font_medium_mf"
local UI_MEDIUM_FONT_SIZE = 22
local UI_SMALL_FONT_SIZE = 18

local function safe_type_name(value)
    if value == NIL_VALUE then return "nil" end
    local value_type = type(value)
    if value_type ~= "userdata" then return value_type end

    -- Avoid tostring() on unknown Diesel userdata. Some engine wrappers do not
    -- provide a safe string conversion on every legacy build.
    local ok_color, r, g, b = pcall(function() return value.r, value.g, value.b end)
    if ok_color and type(r) == "number" and type(g) == "number" and type(b) == "number" then
        return "Color"
    end
    local ok_vector, x, y, z = pcall(function() return value.x, value.y, value.z end)
    if ok_vector and type(x) == "number" and type(y) == "number" and type(z) == "number" then
        return "Vector3"
    end
    local ok_rotation, yaw = pcall(function() return value:yaw() end)
    if ok_rotation and type(yaw) == "number" then return "Rotation" end
    return "userdata"
end

local function count_items(tbl)
    local count = 0
    if type(tbl) == "table" then
        for _ in pairs(tbl) do count = count + 1 end
    end
    return count
end

local function key_less(a, b)
    local ta, tb = type(a), type(b)
    if ta == "number" and tb == "number" then return a < b end
    if ta == "string" and tb == "string" then
        local la, lb = a:lower(), b:lower()
        if la == lb then return a < b end
        return la < lb
    end
    if ta == "boolean" and tb == "boolean" then return a == false and b == true end
    if ta ~= tb then return ta < tb end
    -- Avoid converting unknown userdata/table keys to strings in sort callbacks.
    return false
end

local function key_display_text(key)
    local key_type = type(key)
    if key_type == "string" then return key end
    if key_type == "number" then return "[" .. string.format("%.14g", key) .. "]" end
    if key_type == "boolean" then return key and "[true]" or "[false]" end
    if key_type == "table" then return "[<table-key>]" end
    if key_type == "userdata" then return "[<userdata-key>]" end
    if key_type == "function" then return "[<function-key>]" end
    if key_type == "thread" then return "[<thread-key>]" end
    return "[<unknown-key>]"
end

local function path_key_to_string(key)
    local key_type = type(key)
    if key_type == "number" then
        return "[" .. string.format("%.14g", key) .. "]"
    elseif key_type == "string" and key:match("^[%a_][%w_]*$") then
        return "." .. key
    elseif key_type == "string" then
        return "[" .. string.format("%q", key) .. "]"
    end
    return key_display_text(key)
end

local function path_to_string(path)
    local result = "tweak_data"
    for i = 1, #path do
        result = result .. path_key_to_string(path[i])
    end
    return result
end

-- One canonical formatter is used for both stable change IDs and visible Lua paths.
local function path_with_key(path, key)
    return path_to_string(path) .. path_key_to_string(key)
end

local function browser_time()
    -- Use the engine's monotonic main timer for reliable double-click timing.
    if TimerManager and TimerManager.main then
        local ok, timer = pcall(function() return TimerManager:main() end)
        if ok and timer and timer.time then
            local time_ok, value = pcall(function() return timer:time() end)
            if time_ok and type(value) == "number" then return value end
        end
    end
    return os.clock()
end

local function get_at_path(root, path)
    local current = root
    for i = 1, #path do
        if type(current) ~= "table" then return nil end
        current = rawget(current, path[i])
        if current == nil then return nil end
    end
    return current
end

local function copy_path(path)
    local result = {}
    for i = 1, #(path or {}) do result[i] = path[i] end
    return result
end

-- PAYDAY 2 digests numeric leaves in these TweakData branches into strings.
-- Read them with Application:digest_value(value, false), and write edited
-- numbers back with Application:digest_value(value, true).
local FALLBACK_DIGESTED_ROOTS = {
    money_manager = true,
    experience_manager = true,
    casino = true
}

local function append_path(path, key)
    local result = copy_path(path)
    result[#result + 1] = key
    return result
end

local function is_digested_path(path)
    if type(path) ~= "table" or #path == 0 then return false end
    local root = path[1]

    -- Keep digest handling independent from tweak_data fields so changing or
    -- overriding game tweak values cannot alter the browser's own behaviour.
    return FALLBACK_DIGESTED_ROOTS[root] == true
end

local function reveal_digest_value(value, path)
    if type(value) ~= "string" or not is_digested_path(path) then
        return value
    end
    if not Application then return value end

    local ok, revealed = pcall(function()
        return Application:digest_value(value, false)
    end)
    if ok then
        local numeric = tonumber(revealed)
        if numeric ~= nil then return numeric end
    end
    return value
end

local function store_digest_value(value, path)
    if value == NIL_VALUE then return nil end
    if type(value) ~= "number" or not is_digested_path(path) then
        return value
    end
    if not Application then return value end

    local ok, digested = pcall(function()
        return Application:digest_value(value, true)
    end)
    if ok and digested ~= nil then return digested end
    return value
end

local function normalize_saved_digest_data(data, path)
    -- Older browser builds could save an encoded digest string as a normal
    -- string default. Convert it to a logical number so revert works correctly.
    if is_digested_path(path) and type(data) == "table" and data.kind == "string" and type(data.value) == "string" then
        local decoded = reveal_digest_value(data.value, path)
        if type(decoded) == "number" then
            return { kind = "number", value = decoded }, true
        end
    end
    return data, false
end

local function number_text(value)
    return string.format("%.5f", tonumber(value) or 0):gsub("0+$", ""):gsub("%.$", "")
end

local function make_color(r, g, b, a)
    local color = Color(tonumber(r) or 1, tonumber(g) or 1, tonumber(b) or 1)
    if color.with_alpha then
        return color:with_alpha(tonumber(a) or 1)
    end
    return color
end

local function encode_value_inner(value, state, depth)
    if value == NIL_VALUE or value == nil then return { kind = "nil" } end
    local kind = safe_type_name(value)

    if kind == "number" or kind == "string" or kind == "boolean" then
        return { kind = kind, value = value }
    elseif kind == "table" then
        if state.visited[value] or depth > 8 then return nil end
        state.visited[value] = true
        local entries = {}
        for key, child_value in pairs(value) do
            state.nodes = state.nodes + 1
            if state.nodes > 512 then
                state.visited[value] = nil
                return nil
            end
            local key_type = type(key)
            if key_type ~= "number" and key_type ~= "string" and key_type ~= "boolean" then
                state.visited[value] = nil
                return nil
            end
            local encoded_child = encode_value_inner(child_value, state, depth + 1)
            if not encoded_child then
                state.visited[value] = nil
                return nil
            end
            entries[#entries + 1] = {
                key = { kind = key_type, value = key },
                data = encoded_child
            }
        end
        state.visited[value] = nil
        return { kind = "table", entries = entries }
    elseif kind == "Color" then
        local ok, data = pcall(function()
            return { kind = "Color", r = value.r, g = value.g, b = value.b, a = value.a == nil and 1 or value.a }
        end)
        if ok then return data end
    elseif kind == "Vector3" then
        local ok, data = pcall(function()
            return { kind = "Vector3", x = value.x, y = value.y, z = value.z }
        end)
        if ok then return data end
    elseif kind == "Rotation" then
        local ok, data = pcall(function()
            return { kind = "Rotation", yaw = value:yaw(), pitch = value:pitch(), roll = value:roll() }
        end)
        if ok then return data end
    end
    return nil
end

local function encode_value(value)
    return encode_value_inner(value, { visited = {}, nodes = 0 }, 0)
end

-- Compare serialized values, not live Diesel objects. This lets Apply avoid
-- creating an override when the chosen value is identical to the original.
local function encoded_values_equal(a, b, depth)
    depth = depth or 0
    if a == b then return true end
    if type(a) ~= type(b) or type(a) ~= "table" or depth > 10 then return false end

    -- Serialized Lua tables are stored as an array of key/data records. pairs()
    -- order is not stable, so compare those records by their original key.
    if a.kind == "table" and b.kind == "table" then
        local a_entries = a.entries or {}
        local b_entries = b.entries or {}
        if #a_entries ~= #b_entries then return false end
        for i = 1, #a_entries do
            local a_entry = a_entries[i]
            if type(a_entry) ~= "table" or type(a_entry.key) ~= "table" then return false end
            local found = false
            for j = 1, #b_entries do
                local b_entry = b_entries[j]
                if type(b_entry) == "table" and type(b_entry.key) == "table" and
                   a_entry.key.kind == b_entry.key.kind and a_entry.key.value == b_entry.key.value then
                    if not encoded_values_equal(a_entry.data, b_entry.data, depth + 1) then return false end
                    found = true
                    break
                end
            end
            if not found then return false end
        end
        -- Compare any additional metadata on the encoded table records.
        for key, value in pairs(a) do
            if key ~= "entries" and not encoded_values_equal(value, b[key], depth + 1) then return false end
        end
        for key in pairs(b) do
            if key ~= "entries" and a[key] == nil then return false end
        end
        return true
    end

    for key, value in pairs(a) do
        if not encoded_values_equal(value, b[key], depth + 1) then return false end
    end
    for key in pairs(b) do
        if a[key] == nil then return false end
    end
    return true
end

local function searchable_primitive(value)
    local kind = type(value)
    if kind == "string" then return value
    elseif kind == "number" then return number_text(value)
    elseif kind == "boolean" then return value and "true" or "false" end
    return ""
end

local function decode_value(data, depth)
    if type(data) ~= "table" then return nil end
    depth = depth or 0
    if depth > 8 then return nil end
    if data.kind == "nil" then return NIL_VALUE end
    if data.kind == "table" then
        local result = {}
        for i = 1, #(data.entries or {}) do
            local entry = data.entries[i]
            if type(entry) == "table" and type(entry.key) == "table" then
                local key = entry.key.value
                local value = decode_value(entry.data, depth + 1)
                if key ~= nil and value ~= nil and value ~= NIL_VALUE then result[key] = value end
            end
        end
        return result
    end
    if data.kind == "number" then return tonumber(data.value) end
    if data.kind == "string" then return tostring(data.value or "") end
    if data.kind == "boolean" then return data.value == true end
    if data.kind == "Color" then return make_color(data.r, data.g, data.b, data.a) end
    if data.kind == "Vector3" then return Vector3(data.x or 0, data.y or 0, data.z or 0) end
    if data.kind == "Rotation" then return Rotation(data.yaw or 0, data.pitch or 0, data.roll or 0) end
    return nil
end

local function load_saved_changes_cache()
    if SAVED_CHANGES_CACHE then return SAVED_CHANGES_CACHE end
    SAVED_CHANGES_CACHE = {}
    SAVED_SAFETY_STATE = false

    if not json or not json.decode then return SAVED_CHANGES_CACHE end
    local file = io.open(SAVE_FILE, "r")
    if not file then return SAVED_CHANGES_CACHE end

    local contents = file:read("*all")
    file:close()
    if contents and contents ~= "" then
        local ok, decoded = pcall(json.decode, contents)
        if ok and type(decoded) == "table" then
            if decoded.schema == 2 and type(decoded.changes) == "table" then
                SAVED_CHANGES_CACHE = decoded.changes
                if type(decoded.safety) == "boolean" then
                    SAVED_SAFETY_STATE = decoded.safety
                elseif type(decoded.safety) == "table" then
                    -- One-time migration from older builds. Only the old
                    -- crash_pending value represents an unclean session;
                    -- crash_notice_pending is kept in memory until displayed.
                    SAVED_SAFETY_STATE = decoded.safety.crash_pending == true
                    if decoded.safety.crash_notice_pending == true then
                        RECOVERY_NOTICE_PENDING = true
                        rawset(_G, "__TDB_RECOVERY_NOTICE_PENDING", true)
                    end
                end
            else
                -- Import the flat 2.0 format used by earlier maintenance builds.
                SAVED_CHANGES_CACHE = decoded
            end
        end
    end

    for _, entry in pairs(SAVED_CHANGES_CACHE) do
        if type(entry) == "table" and entry.enabled == nil then entry.enabled = true end
    end
    return SAVED_CHANGES_CACHE
end

local function write_saved_changes_cache(changes)
    if not json or not json.encode then return false end
    changes = changes or load_saved_changes_cache()
    SAVED_SAFETY_STATE = SAVED_SAFETY_STATE == true
    local payload = {
        schema = 2,
        changes = changes,
        safety = SAVED_SAFETY_STATE
    }
    local ok, encoded = pcall(json.encode, payload)
    if not ok or not encoded then
        log("[TweakData Browser] Could not encode saved changes.")
        return false
    end

    local file = io.open(SAVE_FILE, "w")
    if not file then
        log("[TweakData Browser] Could not open save file: " .. tostring(SAVE_FILE))
        return false
    end
    file:write(encoded)
    file:close()
    return true
end

local function set_safety_state(value)
    local changes = load_saved_changes_cache()
    SAVED_SAFETY_STATE = value == true
    write_saved_changes_cache(changes)
end

local function set_recovery_notice_pending(value)
    RECOVERY_NOTICE_PENDING = value == true
    rawset(_G, "__TDB_RECOVERY_NOTICE_PENDING", RECOVERY_NOTICE_PENDING)
end

local function is_recovery_notice_pending()
    -- Read the shared runtime marker so ReLua-wrapped callbacks do not keep
    -- using a stale local value from the previous script load.
    return rawget(_G, "__TDB_RECOVERY_NOTICE_PENDING") == true
end

local function save_clean_shutdown()
    -- A normal quit must clear the only persisted safety flag.
    set_safety_state(false)
end

-- Wrappers survive ReLua, so point them at the newest script-local functions
-- instead of letting them retain stale save caches from an earlier Lua load.
rawset(_G, "__TDB_SAVE_CLEAN_SHUTDOWN", save_clean_shutdown)

local function install_clean_shutdown_hooks()
    local function wrap_method(owner, name)
        if type(owner) ~= "table" or type(owner[name]) ~= "function" then return end
        local marker = "_tdb_guard_" .. name
        if owner[marker] then return end
        local original = owner[name]
        owner[name] = function(self, ...)
            local save_callback = rawget(_G, "__TDB_SAVE_CLEAN_SHUTDOWN")
            if type(save_callback) == "function" then save_callback() end
            return original(self, ...)
        end
        owner[marker] = true
    end
    if MenuCallbackHandler then
        wrap_method(MenuCallbackHandler, "quit_game")
        wrap_method(MenuCallbackHandler, "quit_to_desktop")
    end
    if MenuManager then
        wrap_method(MenuManager, "quit_game")
        wrap_method(MenuManager, "quit_to_desktop")
    end
end

local function apply_saved_changes_to_tweak_data()
    if not tweak_data then return false end
    local changes = load_saved_changes_cache()
    local migrated = false

    for _, entry in pairs(changes) do
        if type(entry) == "table" and type(entry.path) == "table" and entry.key ~= nil then
            local parent = get_at_path(tweak_data, entry.path)
            if type(parent) == "table" then
                local value_path = append_path(entry.path, entry.key)
                -- Defaults are stored in their readable/logical form, not as
                -- the engine's encoded digest string.
                if entry.default == nil then
                    local original = reveal_digest_value(rawget(parent, entry.key), value_path)
                    entry.default = encode_value(original)
                    if entry.default then migrated = true end
                else
                    local normalized, changed = normalize_saved_digest_data(entry.default, value_path)
                    if changed then
                        entry.default = normalized
                        migrated = true
                    end
                end

                if entry.enabled ~= false then
                    local value = decode_value(entry.data)
                    if value ~= nil then
                        if value == NIL_VALUE then value = nil end
                        rawset(parent, entry.key, store_digest_value(value, value_path))
                    end
                end
            end
        end
    end

    if migrated then write_saved_changes_cache(changes) end
    return true
end

-- This is deliberately the only place where the persisted safety value is
-- inspected. It is invoked from MenuTitlescreenState:at_enter, i.e. when the
-- Press Any Key screen is entered, never during gameplay or state transitions.
local function run_startup_safety_check()
    if not tweak_data then return false end

    if rawget(_G, "__TDB_STARTUP_SAFETY_CHECKED") == true then
        -- ReLua may reload this file in an already-running game. Reapply
        -- current saved overrides if needed, but never inspect safety again.
        install_clean_shutdown_hooks()
        return apply_saved_changes_to_tweak_data()
    end

    rawset(_G, "__TDB_STARTUP_SAFETY_CHECKED", true)
    local changes = load_saved_changes_cache()

    if SAVED_SAFETY_STATE == true then
        -- safety=true at the title screen means the previous game did not
        -- reach a clean quit. Disable every saved override and queue a notice.
        for _, entry in pairs(changes or {}) do
            if type(entry) == "table" then entry.enabled = false end
        end
        set_recovery_notice_pending(true)
        log("[TweakData Browser] Safety recovery: previous session ended without a clean exit; saved overrides disabled.")
    end

    -- Arm this run at the title screen. From here until a clean quit, a crash
    -- leaves safety=true in the save file.
    SAVED_SAFETY_STATE = true
    write_saved_changes_cache(changes)
    install_clean_shutdown_hooks()

    return apply_saved_changes_to_tweak_data()
end

function TweakdataListGui:_load_changes()
    self._changes = load_saved_changes_cache()
end

function TweakdataListGui:_save_changes()
    self:_load_changes()
    -- Do not modify the session safety marker when saving browser edits.
    if not write_saved_changes_cache(self._changes) then
        self._save_status = "Save failed"
        self:_update_status_text()
        return false
    end

    self._save_status = "Saved"
    self:_update_saved_button()
    self:_update_status_text()
    return true
end

function TweakdataListGui:_apply_saved_changes()
    self:_load_changes()
    apply_saved_changes_to_tweak_data()
end

function TweakdataListGui:_record_change(key, value, default_data)
    self:_load_changes()
    local encoded = encode_value(value)
    if not encoded then
        self._save_status = "Type not saveable"
        self:_update_status_text()
        return false
    end

    local path = copy_path(self._table_path)
    local id = path_with_key(path, key)
    local existing = self._changes[id]
    self._changes[id] = {
        path = path,
        key = key,
        data = encoded,
        default = default_data or (existing and existing.default),
        enabled = true
    }
    return self:_save_changes()
end

function TweakdataListGui:digest_value_reveal(value, path)
    return reveal_digest_value(value, path or self._table_path)
end

function TweakdataListGui:table_to_browse()
    return get_at_path(tweak_data, self._table_path) or tweak_data
end

function TweakdataListGui:_make_fine_text(text)
    if alive(text) then
        -- Use the game's own text_rect-based sizing helper. It measures the
        -- rendered glyphs with the actual Diesel font instead of guessing from
        -- character count, which was clipping breadcrumb labels on some scales.
        self:make_fine_text(text)
        return true
    end
    return false
end

function TweakdataListGui:_measure_fine_text_width(parent, value, size)
    if not alive(parent) then return math.max(1, #tostring(value or "") * (size or UI_SMALL_FONT_SIZE) * 0.5) end

    local probe = parent:text({
        name = "fine_text_measure",
        text = tostring(value or ""),
        x = 0, y = 0, w = math.max(1, parent:w()), h = math.max(20, size or UI_SMALL_FONT_SIZE),
        font = UI_FONT,
        font_size = size or UI_SMALL_FONT_SIZE,
        color = UI.text,
        align = "left",
        vertical = "center",
        word_wrap = false,
        layer = 1,
        visible = false
    })

    self:_make_fine_text(probe)
    local measured = math.max(1, math.ceil(probe:w()))
    if alive(probe:parent()) then
        probe:parent():remove(probe)
    end
    return measured
end

-- Fit a label to the exact free space left before the value column.  Work in
-- UTF-8-safe byte boundaries so non-ASCII tweak keys are never cut mid-character.
function TweakdataListGui:_fit_fine_text(parent, value, max_width, size)
    value = tostring(value or "")
    max_width = math.max(0, math.floor(max_width or 0))
    if max_width <= 0 then return "" end

    if self:_measure_fine_text_width(parent, value, size) <= max_width then
        return value
    end

    local ellipsis = "..."
    local ellipsis_width = self:_measure_fine_text_width(parent, ellipsis, size)
    if ellipsis_width > max_width then return "" end

    local function safe_prefix_length(source, byte_count)
        local cut = math.min(#source, math.max(0, byte_count))
        while cut > 0 do
            local next_byte = string.byte(source, cut + 1)
            if not next_byte or next_byte < 128 or next_byte > 191 then break end
            cut = cut - 1
        end
        return cut
    end

    local low, high, best = 0, #value, ""
    while low <= high do
        local middle = math.floor((low + high) / 2)
        local cut = safe_prefix_length(value, middle)
        local candidate = value:sub(1, cut) .. ellipsis
        if self:_measure_fine_text_width(parent, candidate, size) <= max_width then
            best = value:sub(1, cut)
            low = middle + 1
        else
            high = middle - 1
        end
    end
    return best .. ellipsis
end

function TweakdataListGui:_add_text(parent, name, value, x, y, w, h, size, color, align, use_fine_text)
    local is_live_data = name == "key" or name == "value" or name == "selected_name" or
                         name == "saved_path" or name == "saved_changed_value" or
                         name == "saved_default_value" or name == "table_inspector_path" or
                         name == "field_value" or
                         (type(name) == "string" and (name:match("^child_key_") or name:match("^child_value_")))
    if not is_live_data then value = tdb_tr(tostring(value or "")) end
    local text = parent:text({
        name = name,
        text = tostring(value or ""),
        x = x, y = y, w = w, h = h,
        font = UI_FONT,
        font_size = size or UI_SMALL_FONT_SIZE,
        color = color or UI.text,
        align = align or "left",
        vertical = "center",
        word_wrap = false,
        layer = 5
    })

    if use_fine_text then
        self:_make_fine_text(text)
        -- make_fine_text shrinks the text object to glyph bounds; restore vertical
        -- centering relative to the original row/panel rather than leaving it at the top.
        local fine_height = text:h()
        text:set_y(y + math.max(0, math.floor((h - fine_height) / 2)))
        -- Keep centre/right alignment relative to the supplied layout box even
        -- after fine_text replaces the box with the exact rendered dimensions.
        if align == "center" then
            text:set_x(x + math.max(0, (w - text:w()) / 2))
        elseif align == "right" then
            text:set_x(x + math.max(0, w - text:w()))
        end
    end

    return text
end

function TweakdataListGui:_add_button(parent, label, x, y, w, h, action, data, color, font_size)
    local button = parent:panel({ x = x, y = y, w = w, h = h, layer = 20 })
    button:rect({ color = color or UI.panel_alt, alpha = 1, layer = -1 })
    self:_add_text(button, "label", label, 5, 0, w - 10, h, font_size or UI_SMALL_FONT_SIZE, UI.text, "center")
    self._actions[#self._actions + 1] = { panel = button, action = action, data = data }
    return button
end

function TweakdataListGui:_add_field(parent, label, value, x, y, w, h, field, selected)
    local panel = parent:panel({ x = x, y = y, w = w, h = h, layer = 10 })
    panel:rect({ color = selected and Color("29494D") or UI.panel_alt, alpha = 1, layer = -1 })
    self:_add_text(panel, "field_label", label, 8, 0, w * 0.37, h, UI_SMALL_FONT_SIZE, selected and UI.accent or UI.muted)
    self:_add_text(panel, "field_value", value, w * 0.39, 0, w * 0.59 - 8, h, UI_SMALL_FONT_SIZE, UI.text, "right")
    self._actions[#self._actions + 1] = { panel = panel, action = "field", data = field }
    return panel
end

function TweakdataListGui:_setup_searchbox(box, parent, x, y, w)
    -- Do not call set_font/set_font_size/set_color on SearchBoxGuiObject text
    -- objects here. On legacy PAYDAY 2 builds these calls can enter an unsafe
    -- native text/font path and cause an access violation while the menu opens.
    -- The browser's own labels still use the frozen UI_FONT/UI_*_FONT_SIZE
    -- constants; leave the engine-owned search widget's typography untouched.
    if not box or not box.panel or not box.text or not box.placeholder_text then
        return false
    end
    box.panel:set_w(w)
    box.panel:set_x(x)
    box.panel:set_y(y)
    box.panel:child(0):set_w(box.panel:w())
    box.panel:child(1):hide()
    box.placeholder_text:set_w(box.panel:w())
    box.placeholder_text:set_center_x(box.panel:w() / 2)
    box.text:set_w(box.panel:w())
    box.text:set_center_x(box.panel:w() / 2)
    box.panel:set_layer(60)
    BoxGuiObject:new(box.panel, { sides = { 1, 1, 1, 1 } })
    return true
end

-- SearchBoxGuiObject instances use the game's shared keyboard-search input.
-- Only one box may own it at a time, otherwise typing into the value editor
-- can also trigger the table filter.
function TweakdataListGui:_set_input_focus(owner)
    -- SearchBoxGuiObject uses the game's shared keyboard-search channel.
    -- Disconnect both first, then let only the clicked/activated box reconnect.
    self._input_owner = owner
    if self._searchbox then self._searchbox:disconnect_search_input() end
    if self._global_searchbox then self._global_searchbox:disconnect_search_input() end
    if self._editor_input then self._editor_input:disconnect_search_input() end
end

function TweakdataListGui:_setup(is_start_page, component_data)
    TweakdataListGui.super._setup(self, is_start_page, component_data)

    self._tweak_panel = self._panel:panel({ name = "tweakdata_browser_root", layer = 200 })
    self._panel:key_press(callback(self, self, "key_press"))
    -- MenuGuiComponentGeneric does not guarantee that this component's
    -- workspace is connected to the keyboard on every legacy PAYDAY 2 build.
    -- Connect it explicitly so our panel key_press handler receives arrows,
    -- Enter and Escape while this component is open.
    if self._ws and self._ws.connect_keyboard and Input and Input.keyboard then
        pcall(function()
            self._ws:connect_keyboard(Input:keyboard())
        end)
    end
    -- Install MenuInput.back only once MenuInput has been loaded by the game.
    if install_menu_input_back_hook then
        install_menu_input_back_hook()
    end
    self._title_text:hide()
    local old_back_button = self._panel:child("back_button")
    if old_back_button then old_back_button:hide() end
    self._outline_panel:hide()

    self._table_path = {}
    self._selected_key = nil
    self._selected_table = false
    self._editor_open = false
    self._inspector_page = 1
    self._cursor_key = nil
    self._cursor_index = 1
    self._last_keyboard_action = nil
    self._last_keyboard_action_time = 0
    self._escape_consumed_at = nil
    self._last_table_click = nil
    self._last_row_click = nil
    self._last_global_click = nil
    self._modal_panel = nil
    self._modal_open = false
    self._modal_actions = {}
    self._drag_slider = nil
    self._page = 1
    self._last_search = ""
    self._global_search_query = ""
    self._global_search_active = false
    self._global_search_results = {}
    self._global_search_complete = true
    self._global_search_truncated = false
    self._global_search_stack = nil
    self._global_search_scanned = 0
    self._global_search_last_rendered = 0
    self._global_selected_record = nil
    self._save_status = "Auto-save enabled"
    self._row_panels = {}
    self._actions = {}
    self._show_saved = false
    self._selected_change_id = nil
    self:_apply_saved_changes()
    TweakDataBrowser_Instance = self

    local w, h = self._tweak_panel:w(), self._tweak_panel:h()
    local left_w = math.floor(w * 0.57)
    local gap = 12
    -- More vertical room for the title, global search and compact keyboard help.
    local top = 122
    local content_h = h - top - 10

    self._topbar = self._tweak_panel:panel({ name = "topbar", x = 0, y = 0, w = w, h = 114, layer = 205 })
    self._topbar:rect({ color = UI.background, alpha = 0.98, layer = -1 })

    -- Keep the mod title above the global search, with a slightly larger type size.
    self:_add_text(self._topbar, "browser_title", "TWEAKDATA BROWSER 2.0", 10, 2, w - 20, 26, 21, UI.accent, "left", true)

    -- Global search scans tweak_data incrementally so large legacy tables do not freeze the menu.
    SearchBoxGuiObject.MAX_SEARCH_LENGTH = 256
    self._global_searchbox = SearchBoxGuiObject:new(self._topbar, self._ws, "")
    local global_search_w = math.floor(w * 0.48) - 12
    self:_setup_searchbox(self._global_searchbox, self._topbar, 10, 32, global_search_w)
    self._global_searchbox.placeholder_text:set_text(tdb_tr("Search all tweak_data..."))
    self._global_searchbox:register_callback(callback(self, self, "update_global_search", false))

    -- Compact keyboard-navigation legend.  Fine-text sizing makes the text's
    -- actual height available, then it is vertically centred inside the panel.
    local legend_x = global_search_w + 24
    local legend_w = math.max(120, w - legend_x - 12)
    local legend = self._topbar:panel({ name = "keyboard_navigation_legend", x = legend_x, y = 32, w = legend_w, h = 30, layer = 12 })
    legend:rect({ color = UI.panel_alt, alpha = 0.95, layer = -1 })
    local legend_text = self:_add_text(legend, "keyboard_navigation_help",
        "UP / DOWN  PREVIEW    ENTER  OPEN / EDIT    LEFT / RIGHT  PAGE    ESC  CANCEL / BACK",
        8, 0, legend_w - 16, 30, 13, UI.muted, "center", true)
    if alive(legend_text) then
        legend_text:set_y(math.max(0, math.floor((legend:h() - legend_text:h()) / 2)))
    end

    self:_add_button(self._topbar, "ROOT", 8, 72, 62, 32, "root")
    self:_add_button(self._topbar, "UP", 76, 72, 52, 32, "up")
    local middle_w = math.max(100, w - 485)
    self._breadcrumb_panel = self._topbar:panel({ name = "breadcrumbs", x = 140, y = 76, w = middle_w, h = 25, layer = 15 })
    -- All edits are persisted automatically; there is no redundant manual SAVE button.
    self._saved_button = self:_add_button(self._topbar, "CHANGED TWEAKDATA LIST", w - 334, 72, 210, 32, "saved_manager", nil, nil, 14)
    self:_add_button(self._topbar, "BACK [ESC]", w - 116, 72, 108, 32, "esc_back")

    self._top_actions = {}
    for i = 1, #self._actions do self._top_actions[i] = self._actions[i] end
    self._breadcrumb_actions = {}

    self._left_panel = self._tweak_panel:panel({ name = "browser_panel", x = 10, y = top, w = left_w - 15, h = content_h, layer = 205 })
    self._left_panel:rect({ color = UI.panel, alpha = 0.97, layer = -1 })
    self._left_panel:rect({ color = UI.border, h = 2, layer = 1 })

    self._right_panel = self._tweak_panel:panel({ name = "inspector_panel", x = left_w + gap, y = top, w = w - left_w - gap - 10, h = content_h, layer = 205 })
    self._right_panel:rect({ color = UI.panel, alpha = 0.97, layer = -1 })
    self._right_panel:rect({ color = UI.border, h = 2, layer = 1 })

    self._searchbox = SearchBoxGuiObject:new(self._left_panel, self._ws, self._last_search)
    self:_setup_searchbox(self._searchbox, self._left_panel, 10, 10, self._left_panel:w() - 20)
    self._searchbox.placeholder_text:set_text(tdb_tr("Filter this table..."))
    self._searchbox:register_callback(callback(self, self, "update_search", false))

    self._editor_input = SearchBoxGuiObject:new(self._right_panel, self._ws, "")
    self:_setup_searchbox(self._editor_input, self._right_panel, 10, self._right_panel:h() - 58, self._right_panel:w() - 20)
    self._editor_input.placeholder_text:set_text(tdb_tr("Type the selected value here..."))

    self._input_owner = nil
    self._searchbox:disconnect_search_input()
    self._global_searchbox:disconnect_search_input()
    self._editor_input:disconnect_search_input()

    self._list_area = self._left_panel:panel({
        name = "list_area", x = 10, y = 58,
        w = self._left_panel:w() - 20,
        h = self._left_panel:h() - 110,
        layer = 5
    })
    self._page_controls = self._left_panel:panel({
        name = "page_controls", x = 0, y = self._left_panel:h() - 43,
        w = self._left_panel:w(), h = 30, layer = 10
    })

    self._page_text = self:_add_text(self._left_panel, "page_text", "", 10, self._left_panel:h() - 43, self._left_panel:w() - 170, 25, UI_SMALL_FONT_SIZE, UI.muted, "center")
    self._right_content = self._right_panel:panel({ name = "inspector_content", x = 0, y = 0, w = self._right_panel:w(), h = self._right_panel:h(), layer = 10 })
    self._editor_actions = {}
    self._page_actions = {}

    self:_update_saved_button()
    self:open_tweak_table(self:table_to_browse(), true)
end

function TweakdataListGui:_update_status_text()
    if alive(self._status_text) then
        self._status_text:set_text(tdb_tr(self._save_status or ""))
        self._status_text:set_color((self._save_status or ""):find("fail") and UI.red or UI.green)
    end
end

function TweakdataListGui:_saved_count()
    self:_load_changes()
    return count_items(self._changes)
end

function TweakdataListGui:_update_saved_button()
    if alive(self._saved_button) then
        local label = self._saved_button:child("label")
        if label then label:set_text(tdb_format("CHANGED TWEAKDATA LIST (%s)", tostring(self:_saved_count()))) end
    end
end

function TweakdataListGui:_refresh_breadcrumbs()
    if not alive(self._breadcrumb_panel) then return end
    self._breadcrumb_panel:clear()
    self._breadcrumb_actions = {}

    -- Render the path like Lua source instead of a chain of separated buttons:
    -- tweak_data.menu[1].some_value. Each token remains clickable and navigates
    -- to the corresponding parent table.
    local segments = { { label = "tweak_data", depth = 0 } }
    for i = 1, #self._table_path do
        local key = self._table_path[i]
        segments[#segments + 1] = { label = path_key_to_string(key), depth = i }
    end

    local available_w = self._breadcrumb_panel:w()
    local widths = {}
    local total_w = 0
    for i = 1, #segments do
        -- Measure each segment with PAYDAY 2's fine_text helper. This uses the
        -- real rendered width for the active font and font size, preventing
        -- the last characters of paths such as tweak_data.updates.tables from
        -- being clipped by an undersized hit panel.
        widths[i] = self:_measure_fine_text_width(self._breadcrumb_panel, segments[i].label, UI_SMALL_FONT_SIZE) + 2
        total_w = total_w + widths[i]
    end

    local first_visible = 1
    local show_ellipsis = false
    local ellipsis_w = self:_measure_fine_text_width(self._breadcrumb_panel, "...", UI_SMALL_FONT_SIZE) + 2
    if total_w > available_w then
        local token_space = math.max(1, available_w - ellipsis_w)
        local used_w = 0
        local next_index = #segments
        while next_index >= 1 and used_w + widths[next_index] <= token_space do
            used_w = used_w + widths[next_index]
            next_index = next_index - 1
        end
        first_visible = next_index + 1
        if first_visible > #segments then
            -- The rightmost path component is always retained. If it is wider
            -- than the panel, it is displayed as a measured, shortened token.
            first_visible = #segments
        end
        show_ellipsis = first_visible > 1
    end

    local x = 0
    if show_ellipsis then
        local ellipsis_button = self._breadcrumb_panel:panel({ x = x, y = 0, w = ellipsis_w, h = 23, layer = 20 })
        self:_add_text(ellipsis_button, "path_ellipsis", "...", 0, 0, ellipsis_w, 23, UI_SMALL_FONT_SIZE, UI.muted, "left", true)
        x = x + ellipsis_w
    end

    for i = first_visible, #segments do
        local segment = segments[i]
        local remaining_w = math.max(1, available_w - x)
        local display_label = segment.label
        local button_w = widths[i]

        if button_w > remaining_w then
            -- Shorten only the visible label, not the stored navigation key.
            -- Each candidate is measured with fine_text so it fits exactly.
            local suffix = display_label
            local best = "..."
            for cut = 1, #suffix do
                local candidate = "..." .. suffix:sub(cut)
                local candidate_w = self:_measure_fine_text_width(self._breadcrumb_panel, candidate, UI_SMALL_FONT_SIZE) + 2
                if candidate_w <= remaining_w then
                    best = candidate
                    button_w = candidate_w
                    break
                end
            end
            display_label = best
            button_w = math.min(button_w, remaining_w)
        end
        if button_w <= 0 then break end

        -- The clickable panel and label now use the exact fine_text width.
        local button = self._breadcrumb_panel:panel({ x = x, y = 0, w = button_w, h = 23, layer = 20 })
        self:_add_text(
            button,
            "path_token",
            display_label,
            0,
            0,
            button_w,
            23,
            UI_SMALL_FONT_SIZE,
            segment.depth == #self._table_path and UI.accent or UI.text,
            "left",
            true
        )
        self._breadcrumb_actions[#self._breadcrumb_actions + 1] = {
            panel = button,
            action = "breadcrumb",
            data = segment.depth
        }
        x = x + button_w
        if x >= available_w then break end
    end
end

function TweakdataListGui:_go_to_depth(depth)
    local path = {}
    for i = 1, math.min(depth or 0, #self._table_path) do path[i] = self._table_path[i] end
    self._table_path = path
    self._show_saved = false
    self._selected_change_id = nil
    self:open_tweak_table(self:table_to_browse())
end

function TweakdataListGui:_toggle_saved_manager()
    self:_set_input_focus(nil)
    self._global_search_active = false
    self._global_search_stack = nil
    self._global_search_results = {}
    self._global_search_query = ""
    self._global_selected_record = nil
    if self._global_searchbox then self:_clear_box(self._global_searchbox) end
    self._show_saved = not self._show_saved
    self._selected_key = nil
    self._selected_table = false
    self._last_table_click = nil
    self._selected_change_id = nil
    self._page = 1
    self._last_search = ""
    self:_clear_box(self._searchbox)
    if self._searchbox and self._searchbox.placeholder_text then
        self._searchbox.placeholder_text:set_text(tdb_tr(self._show_saved and "Search saved tweaks..." or "Filter this table..."))
    end
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_handle_escape()
    if self:_editor_has_focus() then
        self:_cancel_editor()
        return
    end
    if self._input_owner == "global_search" or self._input_owner == "search" then
        self:_set_input_focus(nil)
        return
    end
    if self._show_saved then
        self:_toggle_saved_manager()
        return
    end
    if #self._table_path > 0 then
        self:_go_up()
        return
    end

    TweakDataBrowser_Instance = nil
    if managers and managers.menu then managers.menu:back() end
end

function TweakdataListGui:_clear_box(box)
    if not box then return end
    if (box == self._searchbox and self._input_owner == "search") or
       (box == self._global_searchbox and self._input_owner == "global_search") or
       (box == self._editor_input and self._input_owner == "editor") then
        self._input_owner = nil
    end
    box:disconnect_search_input()
    box:clear_text()
    box:update_caret()
end

function TweakdataListGui:_current_value(key)
    local value_path = append_path(self._table_path, key)
    return self:digest_value_reveal(rawget(self:table_to_browse(), key), value_path)
end

function TweakdataListGui:_value_summary(value)
    local kind = safe_type_name(value)
    if kind == "nil" then return "nil" end
    if kind == "table" then
        return tdb_format("TABLE - %s entries", tostring(count_items(value)))
    elseif kind == "Color" then
        return string.format(tdb_tr("RGBA  %.2f  %.2f  %.2f  %.2f"), value.r, value.g, value.b, value.a or 1)
    elseif kind == "Vector3" then
        return string.format("X %.2f   Y %.2f   Z %.2f", value.x, value.y, value.z)
    elseif kind == "Rotation" then
        return string.format(tdb_tr("Yaw %.1f   Pitch %.1f   Roll %.1f"), value:yaw(), value:pitch(), value:roll())
    elseif kind == "string" then
        local text = tostring(value):gsub("\n", " ")
        if #text > 54 then text = text:sub(1, 51) .. "..." end
        return '"' .. text .. '"'
    end
    if kind == "userdata" then return "<userdata>" end
    if kind == "function" then return "<function>" end
    if kind == "thread" then return "<thread>" end
    local text = tostring(value)
    if #text > 58 then text = text:sub(1, 55) .. "..." end
    return text
end

function TweakdataListGui:_kind_color(kind)
    if kind == "table" then return UI.warning end
    if kind == "boolean" then return UI.blue end
    if kind == "string" then return UI.red end
    if kind == "number" then return UI.accent end
    if kind == "Color" then return Color("DF9BE8") end
    if kind == "Vector3" or kind == "Rotation" then return Color("83B6F2") end
    return UI.muted
end

function TweakdataListGui:_build_key_list(tbl)
    self._keys = {}
    for key in pairs(tbl) do self._keys[#self._keys + 1] = key end
    table.sort(self._keys, key_less)
end

function TweakdataListGui:_filtered_keys()
    local query = (self._last_search or ""):lower()
    local result = {}

    if self._global_search_active then
        for i = 1, #(self._global_search_results or {}) do
            local record = self._global_search_results[i]
            if query == "" or (record.full_path or ""):lower():find(query, 1, true) then
                result[#result + 1] = record
            end
        end
        return result
    end

    if self._show_saved then
        local ids = {}
        for id in pairs(self._changes or {}) do ids[#ids + 1] = id end
        table.sort(ids, function(a, b) return tostring(a):lower() < tostring(b):lower() end)
        for i = 1, #ids do
            local id = ids[i]
            local entry = self._changes[id]
            local path_text = type(entry) == "table" and type(entry.path) == "table" and path_to_string(entry.path) or "tweak_data"
            local full_path = type(entry) == "table" and entry.key ~= nil and path_with_key(entry.path, entry.key) or path_text
            local value = type(entry) == "table" and decode_value(entry.data) or nil
            if query == "" or full_path:lower():find(query, 1, true) or self:_value_summary(value):lower():find(query, 1, true) then
                result[#result + 1] = id
            end
        end
        return result
    end

    for i = 1, #self._keys do
        local key = self._keys[i]
        local value_path = append_path(self._table_path, key)
        local value = self:digest_value_reveal(rawget(self:table_to_browse(), key), value_path)
        if query == "" or key_display_text(key):lower():find(query, 1, true) or self:_value_summary(value):lower():find(query, 1, true) then
            result[#result + 1] = key
        end
    end
    return result
end

function TweakdataListGui:_refresh_path()
    self:_refresh_breadcrumbs()
    pcall(function()
        local active = managers.menu:active_menu()
        local node = active and active.logic and active.logic:selected_node()
        if node and node:parameters() then node:parameters().block_back = false end
    end)
end

function TweakdataListGui:_start_global_search(query)
    query = (query or ""):lower()
    -- The SearchBox callback fires while this box already owns input. Do not
    -- disconnect it here or subsequent keystrokes would stop reaching it.
    self._global_search_query = query
    self._global_search_results = {}
    self._global_search_truncated = false
    self._global_search_scanned = 0
    self._global_search_last_rendered = 0
    self._global_search_last_rendered_scan = 0
    self._global_search_complete = query == ""
    self._global_search_active = query ~= ""
    self._global_search_stack = nil
    self._global_selected_record = nil
    self._table_path = {}
    self:_refresh_path()
    if query == "" and type(tweak_data) == "table" then self:_build_key_list(tweak_data) end
    self._cursor_key = nil
    self._cursor_index = 1
    self._page = 1
    self._show_saved = false
    if self._searchbox and self._searchbox.placeholder_text then
        self._searchbox.placeholder_text:set_text(tdb_tr("Filter this table..."))
    end
    self._selected_change_id = nil
    self._selected_key = nil
    self._selected_table = false
    if self._last_search ~= "" then
        self._last_search = ""
        self:_clear_box(self._searchbox)
    end

    if self._global_search_active then
        if type(tweak_data) == "table" then
            self._global_search_stack = { { tbl = tweak_data, path = {}, last_key = nil } }
        else
            self._global_search_complete = true
        end
    end
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:update_global_search(_, _, search_text)
    if self._input_owner ~= "global_search" then return end
    self:_start_global_search(search_text or "")
end

function TweakdataListGui:_process_global_search(budget)
    if not self._global_search_active or self._global_search_complete or not self._global_search_stack then return end
    local query = self._global_search_query or ""
    if query == "" then return end

    local processed = 0
    local added = 0
    while processed < (budget or GLOBAL_SEARCH_BUDGET) and #self._global_search_stack > 0 do
        if self._global_search_scanned >= GLOBAL_SEARCH_MAX_SCAN or #self._global_search_results >= GLOBAL_SEARCH_MAX_RESULTS then
            self._global_search_truncated = true
            self._global_search_stack = {}
            break
        end

        local node = self._global_search_stack[#self._global_search_stack]
        local key, value = next(node.tbl, node.last_key)
        if key == nil then
            self._global_search_stack[#self._global_search_stack] = nil
        else
            node.last_key = key
            processed = processed + 1
            self._global_search_scanned = self._global_search_scanned + 1

            local key_type = type(key)
            if key_type == "string" or key_type == "number" or key_type == "boolean" then
                local child_path = append_path(node.path, key)
                local full_path = path_to_string(child_path)
                local candidate = full_path
                local readable_value = self:digest_value_reveal(value, child_path)
                local primitive_text = searchable_primitive(readable_value)
                if primitive_text ~= "" then candidate = candidate .. " " .. primitive_text end
                if candidate:lower():find(query, 1, true) then
                    self._global_search_results[#self._global_search_results + 1] = {
                        path = copy_path(node.path),
                        key = key,
                        full_path = full_path,
                        value_kind = type(value)
                    }
                    added = added + 1
                end
            end

            if type(value) == "table" and #node.path < GLOBAL_SEARCH_MAX_DEPTH then
                -- Detect only ancestor cycles, not repeated references through
                -- different branches. This keeps aliased tweak paths searchable.
                local is_cycle = false
                for stack_index = 1, #self._global_search_stack do
                    if self._global_search_stack[stack_index].tbl == value then
                        is_cycle = true
                        break
                    end
                end
                if not is_cycle then
                    self._global_search_stack[#self._global_search_stack + 1] = {
                        tbl = value,
                        path = append_path(node.path, key),
                        last_key = nil
                    }
                end
            end
        end
    end

    if #self._global_search_stack == 0 then
        self._global_search_complete = true
        table.sort(self._global_search_results, function(a, b)
            local a_count = #(a.path or {}) + 1
            local b_count = #(b.path or {}) + 1
            local limit = math.min(a_count, b_count)
            for i = 1, limit do
                local ak, bk
                if i <= #(a.path or {}) then ak = a.path[i] else ak = a.key end
                if i <= #(b.path or {}) then bk = b.path[i] else bk = b.key end
                if ak ~= bk then
                    local at, bt = type(ak), type(bk)
                    if at == "number" and bt == "number" then return ak < bk end
                    if at == "string" and bt == "string" then
                        local al, bl = ak:lower(), bk:lower()
                        if al ~= bl then return al < bl end
                        return ak < bk
                    end
                    if at ~= bt then return at < bt end
                    return key_less(ak, bk)
                end
            end
            return a_count < b_count
        end)
        self._global_search_stack = nil
    end

    -- Render partial results in batches to keep the UI responsive.
    if (added > 0 and #self._global_search_results - self._global_search_last_rendered >= 100) or
       (self._global_search_scanned - (self._global_search_last_rendered_scan or 0) >= 1200) or
       self._global_search_complete then
        self._global_search_last_rendered = #self._global_search_results
        self._global_search_last_rendered_scan = self._global_search_scanned
        self._page = 1
        self:_render_rows()
    elseif alive(self._page_text) then
        local suffix = self._global_search_truncated and "  (LIMIT REACHED)" or ""
        self._page_text:set_text(string.format(tdb_tr("SEARCHING... %s SCANNED / %s MATCHES%s"), tostring(self._global_search_scanned), tostring(#self._global_search_results), tdb_tr(suffix)))
    end
end

local function TweakDataBrowser_ProcessGlobalSearch()
    local browser = TweakDataBrowser_Instance
    if browser and browser._tweak_panel and alive(browser._tweak_panel) and browser._global_search_active then
        local ok, err = pcall(function()
            browser:_process_global_search(GLOBAL_SEARCH_BUDGET)
        end)
        if not ok then
            browser._global_search_active = false
            browser._global_search_stack = nil
            log("[TweakData Browser] Global search stopped safely: " .. tostring(err))
        end
    end
end

-- Use the game setup update hooks instead of relying on component update()
-- so incremental search also progresses while the pause menu is open.
Hooks:Add("SetupPreUpdate", "TweakDataBrowser_GlobalSearchUpdate", TweakDataBrowser_ProcessGlobalSearch)
Hooks:Add("GameSetupPrePausedUpdate", "TweakDataBrowser_GlobalSearchPausedUpdate", TweakDataBrowser_ProcessGlobalSearch)

function TweakdataListGui:update_search(_, _, search_text)
    -- The editor and search control share the game's keyboard-search channel.
    -- Ignore callbacks from that channel while the value editor owns focus.
    if self._input_owner ~= "search" then return end
    self._last_search = search_text or ""
    self._page = 1
    self._cursor_key = nil
    self._cursor_index = 1
    self:_render_rows()
end

function TweakdataListGui:open_tweak_table(tbl, keep_search)
    if type(tbl) ~= "table" then return end
    self._global_search_active = false
    self._global_search_stack = nil
    self._global_search_results = {}
    self._global_search_query = ""
    self._global_selected_record = nil
    self._last_global_click = nil
    if self._global_searchbox then
        self._global_search_query = ""
        self:_clear_box(self._global_searchbox)
    end
    self._show_saved = false
    self._selected_change_id = nil
    if self._searchbox and self._searchbox.placeholder_text then
        self._searchbox.placeholder_text:set_text(tdb_tr("Filter this table..."))
    end
    if not keep_search then
        self._last_search = ""
        self:_clear_box(self._searchbox)
    end
    self._selected_key = nil
    self._selected_table = false
    self._active_field = nil
    self._editor_open = false
    self._inspector_page = 1
    self._cursor_key = nil
    self._cursor_index = 1
    self._last_table_click = nil
    self._last_row_click = nil
    self._page = 1
    self:_refresh_path()
    self:_build_key_list(tbl)
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_render_rows()
    if not alive(self._list_area) then return end
    self._list_area:clear()
    self._page_controls:clear()
    self._row_panels = {}
    self._actions = {}
    for i = 1, #(self._top_actions or {}) do self._actions[#self._actions + 1] = self._top_actions[i] end
    for i = 1, #(self._breadcrumb_actions or {}) do self._actions[#self._actions + 1] = self._breadcrumb_actions[i] end

    local page_size = math.max(1, math.floor((self._list_area:h() - 8) / ROW_HEIGHT))
    local filtered = self:_filtered_keys()
    local pages = math.max(1, math.ceil(#filtered / page_size))
    self._page = math.max(1, math.min(self._page or 1, pages))
    local first = (self._page - 1) * page_size + 1
    local last = math.min(#filtered, first + page_size - 1)

    for index = first, last do
        local key = filtered[index]
        local value, kind, row_label
        local selected
        local row_is_global = self._global_search_active and not self._show_saved

        if row_is_global then
            local record = key
            local parent = get_at_path(tweak_data, record.path)
            value = nil
            if type(parent) == "table" then value = rawget(parent, record.key) end
            value = self:digest_value_reveal(value, append_path(record.path, record.key))
            kind = safe_type_name(value)
            row_label = record.full_path or path_with_key(record.path, record.key)
            selected = self._cursor_key ~= nil and self._cursor_key == record or
                       (self._cursor_key == nil and self._global_selected_record == record)
        elseif self._show_saved then
            local entry = self._changes[key]
            value = type(entry) == "table" and decode_value(entry.data) or nil
            kind = safe_type_name(value)
            local path_text = type(entry) == "table" and type(entry.path) == "table" and path_to_string(entry.path) or "tweak_data"
            row_label = type(entry) == "table" and entry.key ~= nil and path_with_key(entry.path, entry.key) or path_text
            if type(entry) == "table" and entry.enabled == false then row_label = "[OFF] " .. row_label end
            selected = self._cursor_key ~= nil and self._cursor_key == key or
                       (self._cursor_key == nil and self._selected_change_id == key)
        else
            local value_path = append_path(self._table_path, key)
            value = self:digest_value_reveal(rawget(self:table_to_browse(), key), value_path)
            kind = safe_type_name(value)
            row_label = key_display_text(key)
            selected = self._cursor_key ~= nil and self._cursor_key == key or
                       (self._cursor_key == nil and self._selected_key == key)
        end

        local local_index = index - first
        local y = local_index * ROW_HEIGHT
        local row = self._list_area:panel({ x = 0, y = y, w = self._list_area:w(), h = ROW_HEIGHT - 2, layer = 10 })
        row:rect({ color = selected and Color("29494D") or (local_index % 2 == 0 and UI.panel_alt or UI.panel), alpha = 1, layer = -1 })
        row:rect({ x = 0, y = 0, w = 3, h = ROW_HEIGHT - 2, color = selected and UI.accent or self:_kind_color(kind), layer = 1 })
        local row_width = self._list_area:w()
        local key_x = 10
        local right_edge = row_width - 8
        local summary = self:_value_summary(value)
        if kind == "table" and selected and not self._show_saved then
            summary = "DOUBLE-CLICK TO OPEN"
        end

        -- Keep the value at the right edge, but give the path/name every pixel
        -- that remains.  Long paths are clipped only when they would collide
        -- with the value (or its colour swatch), with a 2px safety gap.
        local summary_max_width = math.max(24, math.floor(row_width * 0.48))
        summary = self:_fit_fine_text(row, summary, summary_max_width, UI_SMALL_FONT_SIZE)
        local summary_width = self:_measure_fine_text_width(row, summary, UI_SMALL_FONT_SIZE)
        local value_x = math.max(key_x + 24, right_edge - summary_width)
        local swatch_x = nil
        if kind == "Color" then
            swatch_x = value_x - 24
            value_x = swatch_x + 24
        end
        local key_right = swatch_x and (swatch_x - 2) or (value_x - 2)
        local key_max_width = math.max(0, key_right - key_x)
        local fitted_label = self:_fit_fine_text(row, row_label, key_max_width, UI_SMALL_FONT_SIZE)
        self:_add_text(row, "key", fitted_label, key_x, 0, key_max_width, ROW_HEIGHT - 2, UI_SMALL_FONT_SIZE, UI.text, "left", true)

        if kind == "Color" and swatch_x then
            local swatch = row:panel({ x = swatch_x + 3, y = 6, w = 18, h = 18, layer = 8 })
            swatch:rect({ color = make_color(value.r, value.g, value.b, value.a), alpha = 1, layer = -1 })
            swatch:rect({ color = UI.border, alpha = 0, layer = 1 })
        end
        self:_add_text(row, "value", summary, value_x, 0, math.max(1, right_edge - value_x), ROW_HEIGHT - 2, UI_SMALL_FONT_SIZE, self:_kind_color(kind), "right", true)
        self._row_panels[#self._row_panels + 1] = { panel = row, key = key, saved = self._show_saved, global = row_is_global }
    end

    local page_label
    if self._global_search_active and not self._global_search_complete then
        local suffix = self._global_search_truncated and " (LIMIT REACHED)" or ""
        page_label = string.format(tdb_tr("SEARCHING... %s SCANNED / %s MATCHES%s"), tostring(self._global_search_scanned or 0), tostring(#filtered), tdb_tr(suffix))
    else
        page_label = string.format(tdb_tr("%s-%s of %s     PAGE %s / %s"), tostring(#filtered == 0 and 0 or first), tostring(last), tostring(#filtered), tostring(self._page), tostring(pages))
    end
    if self._show_saved then page_label = tdb_tr("CHANGED TWEAKDATA LIST  |  ") .. page_label end
    if self._global_search_active and self._global_search_complete then page_label = tdb_tr("GLOBAL RESULTS  |  ") .. page_label end
    self._page_text:set_text(page_label)

    local action_start = #self._actions + 1
    local button_w = 74
    self:_add_button(self._page_controls, "PREV", self._left_panel:w() - 166, 0, button_w, 26, "page", -1)
    self:_add_button(self._page_controls, "NEXT", self._left_panel:w() - 84, 0, button_w, 26, "page", 1)
    self._page_actions = {}
    for i = action_start, #self._actions do self._page_actions[#self._page_actions + 1] = self._actions[i] end
    for i = 1, #(self._editor_actions or {}) do
        local item = self._editor_actions[i]
        if item.panel and alive(item.panel) then self._actions[#self._actions + 1] = item end
    end
end

local function new_draft_for_type(kind)
    if kind == "nil" then return { kind = "nil" } end
    if kind == "number" then return { kind = "number", value = 0 } end
    if kind == "string" then return { kind = "string", value = "" } end
    if kind == "boolean" then return { kind = "boolean", value = false } end
    if kind == "Color" then return { kind = "Color", r = 1, g = 1, b = 1, a = 1 } end
    if kind == "Vector3" then return { kind = "Vector3", x = 0, y = 0, z = 0 } end
    if kind == "Rotation" then return { kind = "Rotation", yaw = 0, pitch = 0, roll = 0 } end
    if kind == "table" then return { kind = "table" } end
    return nil
end

local function value_type_index(kind)
    for i = 1, #VALUE_TYPES do
        if VALUE_TYPES[i] == kind then return i end
    end
    return 1
end

function TweakdataListGui:_make_draft(value)
    local kind = safe_type_name(value)
    if value == NIL_VALUE or value == nil then return { kind = "nil" } end
    if kind == "number" then return { kind = kind, value = value } end
    if kind == "string" then return { kind = kind, value = value } end
    if kind == "boolean" then return { kind = kind, value = value } end
    if kind == "Color" then return { kind = kind, r = value.r, g = value.g, b = value.b, a = value.a == nil and 1 or value.a } end
    if kind == "Vector3" then return { kind = kind, x = value.x, y = value.y, z = value.z } end
    if kind == "Rotation" then return { kind = kind, yaw = value:yaw(), pitch = value:pitch(), roll = value:roll() } end
    return { kind = kind }
end

function TweakdataListGui:_select_key(key)
    self._editor_open = false
    self._selected_key = key
    self._cursor_key = key
    self._selected_table = false
    local current_value = self:_current_value(key)
    self._draft = self:_make_draft(current_value)
    self._original_kind = safe_type_name(current_value)
    self._active_field = nil
    self:_clear_box(self._editor_input)
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_select_table(key)
    -- Single-clicking a table selects it for preview; it does not navigate.
    self._editor_open = false
    self._selected_key = key
    self._cursor_key = key
    self._selected_table = true
    self._inspector_page = 1
    self._draft = { kind = "table" }
    self._original_kind = "table"
    self._active_field = nil
    self:_clear_box(self._editor_input)
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_apply_active_field()
    if not self._active_field or not self._draft then
        self._editor_open = false
        return true
    end
    local text = self._editor_input.text:text() or ""
    local draft = self._draft
    local field = self._active_field

    if draft.kind == "string" and field == "value" then
        draft.value = text
    elseif draft.kind == "number" or draft.kind == "Color" or draft.kind == "Vector3" or draft.kind == "Rotation" then
        local value = tonumber(text)
        if value == nil then
            self._save_status = "Enter a valid number"
            self:_update_status_text()
            return false
        end
        if draft.kind == "number" then
            draft.value = value
        else
            draft[field] = value
            if draft.kind == "Color" then draft[field] = math.max(0, math.min(1, value)) end
        end
    end

    self._active_field = nil
    self._editor_open = false
    self:_clear_box(self._editor_input)
    return true
end

function TweakdataListGui:_activate_field(field)
    if not self._draft then return end
    if self._active_field and not self:_apply_active_field() then return end

    self:_set_input_focus("editor")
    self._active_field = field
    self._editor_open = true
    local value = self._draft[field]
    if value == nil then value = self._draft.value end
    self._editor_input.text:set_text(tostring(value or ""))
    local length = utf8 and utf8.len and utf8.len(tostring(value or "")) or #(tostring(value or ""))
    self._editor_input.text:set_selection(length, length)
    self._editor_input:connect_search_input()
    self:_draw_inspector()
end

function TweakdataListGui:_draft_to_value()
    local draft = self._draft
    if not draft then return nil end
    if draft.kind == "nil" then return NIL_VALUE end
    if draft.kind == "table" then return {} end
    if draft.kind == "number" or draft.kind == "string" or draft.kind == "boolean" then return draft.value end
    if draft.kind == "Color" then return make_color(draft.r, draft.g, draft.b, draft.a) end
    if draft.kind == "Vector3" then return Vector3(draft.x, draft.y, draft.z) end
    if draft.kind == "Rotation" then return Rotation(draft.yaw, draft.pitch, draft.roll) end
    return nil
end

function TweakdataListGui:_request_commit_editor()
    if not self._selected_key or not self._draft then return end
    if not self:_apply_active_field() then return end
    if self._draft.kind ~= self._original_kind then
        self:_show_type_warning()
        return
    end
    self:_commit_editor(true)
end

function TweakdataListGui:_commit_editor(type_warning_confirmed)
    if not self._selected_key or not self._draft then return end
    if not self:_apply_active_field() then return end
    if self._draft.kind ~= self._original_kind and not type_warning_confirmed then
        self:_show_type_warning()
        return
    end

    local draft_value = self:_draft_to_value()
    if draft_value == nil then return end
    if self._draft.kind == "table" and self._original_kind == "table" then
        self._save_status = "Tables are browsed, not replaced with a new empty table. Choose another type to convert it."
        self:_update_status_text()
        return
    end
    local value = draft_value
    if value == NIL_VALUE then value = nil end

    local current_table = self:table_to_browse()
    local path = copy_path(self._table_path)
    local value_path = append_path(path, self._selected_key)
    local id = path_with_key(path, self._selected_key)
    local existing = self._changes and self._changes[id]
    local current_value = self:digest_value_reveal(rawget(current_table, self._selected_key), value_path)
    local default_data = existing and existing.default or encode_value(current_value)
    local normalized_default, digest_migrated = normalize_saved_digest_data(default_data, value_path)
    if digest_migrated then
        default_data = normalized_default
        if existing then existing.default = normalized_default end
    end
    if not default_data then
        self._save_status = "Cannot save: original value type cannot be restored safely"
        self:_update_status_text()
        return
    end

    local edited_data = encode_value(draft_value)
    if not edited_data then
        self._save_status = "This value cannot be serialized safely"
        self:_update_status_text()
        return
    end

    -- If the editor value equals the stored default, remove the override
    -- instead of persisting a redundant changed-tweak entry.
    if encoded_values_equal(edited_data, default_data) then
        local previous_runtime_value = current_value
        local previous_entry = existing
        self._changes = self._changes or {}
        self._changes[id] = nil
        local default_value = decode_value(default_data)
        if default_value == NIL_VALUE then default_value = nil end
        rawset(current_table, self._selected_key, store_digest_value(default_value, value_path))
        if not self:_save_changes() then
            if previous_entry then self._changes[id] = previous_entry end
            rawset(current_table, self._selected_key, store_digest_value(previous_runtime_value, value_path))
            return
        end
        self._save_status = "Value matches default; override removed"
        self:_update_status_text()
        self._draft = self:_make_draft(default_value)
        self._original_kind = self._draft.kind
        self:_render_rows()
        self:_draw_inspector()
        return
    end

    rawset(current_table, self._selected_key, store_digest_value(value, value_path))
    if not self:_record_change(self._selected_key, draft_value, default_data) then
        -- Do not leave a runtime-only or in-memory-only change behind when persistence fails.
        if self._changes then
            if existing then self._changes[id] = existing else self._changes[id] = nil end
        end
        local default_value = decode_value(default_data)
        if default_value == NIL_VALUE then default_value = nil end
        rawset(current_table, self._selected_key, store_digest_value(default_value, value_path))
        return
    end
    self._draft = self:_make_draft(draft_value)
    self._original_kind = self._draft.kind
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_cycle_draft_type(step)
    if not self._draft then return end
    if self._active_field and not self:_apply_active_field() then return end
    local index = value_type_index(self._draft.kind)
    index = ((index - 1 + step) % #VALUE_TYPES) + 1
    local new_draft = new_draft_for_type(VALUE_TYPES[index])
    if new_draft then
        self._draft = new_draft
        self._active_field = nil
        self._editor_open = false
        self:_clear_box(self._editor_input)
        self:_draw_inspector()
    end
end

function TweakdataListGui:_show_type_warning()
    if self._modal_open then return end
    self._modal_open = true
    self._modal_actions = {}
    if not alive(self._modal_panel) then
        self._modal_panel = self._tweak_panel:panel({
            name = "type_change_warning",
            x = 0, y = 0, w = self._tweak_panel:w(), h = self._tweak_panel:h(), layer = 500
        })
    else
        self._modal_panel:show()
        self._modal_panel:clear()
    end
    self._modal_panel:rect({ color = Color("000000"), alpha = 0.82, layer = -2 })
    local box_w = math.min(520, self._modal_panel:w() - 40)
    local box_h = 210
    local box = self._modal_panel:panel({
        x = (self._modal_panel:w() - box_w) / 2,
        y = (self._modal_panel:h() - box_h) / 2,
        w = box_w, h = box_h, layer = 5
    })
    box:rect({ color = UI.panel, alpha = 1, layer = -1 })
    box:rect({ color = UI.warning, h = 3, layer = 1 })
    self:_add_text(box, "warning_title", "WARNING: VALUE TYPE CHANGE", 18, 16, box_w - 36, 30, UI_MEDIUM_FONT_SIZE, UI.warning)
    local from_kind = string.upper(self._original_kind or "unknown")
    local to_kind = string.upper(self._draft and self._draft.kind or "unknown")
    local warning_text = string.format(tdb_tr("Change %s to %s?\nThis can break game logic, menus or saved data.\nThe game may crash. Continue only if you accept the risk."), from_kind, to_kind)
    self:_add_text(box, "warning_message", warning_text, 18, 58, box_w - 36, 76, UI_SMALL_FONT_SIZE, UI.text)
    self._modal_actions = {}
    local continue_button = self:_add_button(box, "CONTINUE", 18, box_h - 54, math.floor((box_w - 46) / 2), 36, "confirm_type_warning", nil, Color("245247"))
    local cancel_button = self:_add_button(box, "CANCEL", 28 + math.floor((box_w - 46) / 2), box_h - 54, math.floor((box_w - 46) / 2), 36, "cancel_type_warning", nil, Color("49353A"))
    self._modal_actions = {
        { panel = continue_button, action = "confirm_type_warning" },
        { panel = cancel_button, action = "cancel_type_warning" }
    }
end

function TweakdataListGui:_close_type_warning()
    self._modal_open = false
    if alive(self._modal_panel) then self._modal_panel:hide() end
    self._modal_actions = {}
    self:_draw_inspector()
end

function TweakdataListGui:_editor_has_focus()
    return self._editor_open == true or self._active_field ~= nil or self._input_owner == "editor"
end

function TweakdataListGui:_cancel_editor()
    -- Always close and disconnect the editor, even if the selected row changed
    -- while the SearchBox still owned keyboard focus.
    if self._selected_key ~= nil then
        self._draft = self:_make_draft(self:_current_value(self._selected_key))
    end
    self._active_field = nil
    self._editor_open = false
    self:_clear_box(self._editor_input)
    self:_set_input_focus(nil)
    if self._editor_input and self._editor_input.panel and alive(self._editor_input.panel) then
        self._editor_input.panel:hide()
    end
    self:_draw_inspector()
end

function TweakdataListGui:_revert_saved_change(id)
    self:_load_changes()
    local entry = self._changes[id]
    if type(entry) ~= "table" then return end

    local parent = get_at_path(tweak_data, entry.path)
    local value_path = append_path(entry.path, entry.key)
    local normalized_default, migrated = normalize_saved_digest_data(entry.default, value_path)
    if migrated then entry.default = normalized_default end
    local default_value = decode_value(entry.default)
    if type(parent) ~= "table" or entry.key == nil then
        self._save_status = "Tweak path no longer exists"
        self:_update_status_text()
        return
    end
    if default_value == nil then
        self._save_status = "Default value unavailable"
        self:_update_status_text()
        return
    end
    if default_value == NIL_VALUE then default_value = nil end
    rawset(parent, entry.key, store_digest_value(default_value, value_path))

    self._changes[id] = nil
    self._selected_change_id = nil
    self._save_status = "Reverted to default"
    self:_save_changes()
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_toggle_saved_enabled(id)
    self:_load_changes()
    local entry = self._changes[id]
    if type(entry) ~= "table" then return end
    local parent = get_at_path(tweak_data, entry.path)
    if type(parent) ~= "table" or entry.key == nil then
        self._save_status = "Tweak path no longer exists"
        self:_update_status_text()
        return
    end
    local value_path = append_path(entry.path, entry.key)

    if entry.enabled == false then
        local value = decode_value(entry.data)
        if value == nil then
            self._save_status = "Saved value could not be decoded"
            self:_update_status_text()
            return
        end
        if value == NIL_VALUE then value = nil end
        rawset(parent, entry.key, store_digest_value(value, value_path))
        entry.enabled = true
        self._save_status = "Override enabled"
    else
        local default_data = normalize_saved_digest_data(entry.default, value_path)
        local default_value = decode_value(default_data)
        if default_value == nil then
            self._save_status = "Original value unavailable"
            self:_update_status_text()
            return
        end
        if default_value == NIL_VALUE then default_value = nil end
        rawset(parent, entry.key, store_digest_value(default_value, value_path))
        entry.enabled = false
        self._save_status = "Override disabled (kept in Saved Tweaks)"
    end
    self:_save_changes()
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_saved_overrides_all_enabled()
    local any = false
    for _, entry in pairs(self._changes or {}) do
        if type(entry) == "table" then
            any = true
            if entry.enabled == false then return false end
        end
    end
    return any
end

function TweakdataListGui:_toggle_all_saved_enabled()
    self:_load_changes()
    local has_entries = false
    local enable_all = false
    for _, entry in pairs(self._changes or {}) do
        if type(entry) == "table" then
            has_entries = true
            if entry.enabled == false then enable_all = true end
        end
    end
    if not has_entries then
        self._save_status = "No saved tweaks"
        self:_update_status_text()
        return
    end

    local applied = 0
    local skipped = 0
    for _, entry in pairs(self._changes) do
        if type(entry) == "table" and type(entry.path) == "table" and entry.key ~= nil then
            local parent = get_at_path(tweak_data, entry.path)
            local value_path = append_path(entry.path, entry.key)
            if type(parent) == "table" then
                local data = enable_all and entry.data or entry.default
                if not enable_all then
                    local normalized, migrated = normalize_saved_digest_data(data, value_path)
                    data = normalized
                    if migrated then entry.default = normalized end
                end
                local value = decode_value(data)
                if value ~= nil then
                    if value == NIL_VALUE then value = nil end
                    rawset(parent, entry.key, store_digest_value(value, value_path))
                    entry.enabled = enable_all
                    applied = applied + 1
                else
                    skipped = skipped + 1
                end
            else
                skipped = skipped + 1
            end
        end
    end

    local batch_status = tdb_format(enable_all and "Enabled %s saved tweaks" or "Disabled %s saved tweaks", tostring(applied))
    if skipped > 0 then batch_status = batch_status .. tdb_format(" (%s skipped)", tostring(skipped)) end
    self:_save_changes()
    self._save_status = batch_status
    self:_update_status_text()
    self:_render_rows()
    self:_draw_inspector()
end

function TweakdataListGui:_open_saved_change(id)
    local entry = self._changes and self._changes[id]
    if type(entry) ~= "table" or type(entry.path) ~= "table" then return end
    self._show_saved = false
    self._selected_table = false
    self._last_table_click = nil
    self._table_path = copy_path(entry.path)
    self:open_tweak_table(self:table_to_browse())
    if entry.key ~= nil then self:_select_key(entry.key) end
end

function TweakdataListGui:_draw_saved_inspector(editor_action_start)
    local saved_action_start = #self._actions + 1
    self:_add_text(self._right_content, "saved_header", "CHANGED TWEAKDATA LIST", 14, 12, self._right_content:w() - 28, 28, UI_MEDIUM_FONT_SIZE, UI.accent)
    local id = self._selected_change_id
    local entry = id and self._changes[id]
    local batch_label = self:_saved_overrides_all_enabled() and "DISABLE ALL OVERRIDES" or "ENABLE ALL OVERRIDES"
    self:_add_button(self._right_content, batch_label, 14, 46, self._right_content:w() - 28, 32, "toggle_all_saved_enabled", nil, Color("35495B"))

    if type(entry) ~= "table" then
        self._editor_input.panel:hide()
        self:_add_text(self._right_content, "saved_empty", "Select a changed tweak to inspect it, open its location, disable it or restore its original value.", 18, 92, self._right_content:w() - 36, 90, UI_SMALL_FONT_SIZE, UI.muted)
        self._status_text = self:_add_text(self._right_content, "status", self._save_status, 10, self._right_content:h() - 28, self._right_content:w() - 20, 20, UI_SMALL_FONT_SIZE, UI.green)
        for i = editor_action_start, #self._actions do self._editor_actions[#self._editor_actions + 1] = self._actions[i] end
        return
    end

    local path_text = path_with_key(entry.path, entry.key)
    local changed = decode_value(entry.data)
    local default_value = decode_value(entry.default)
    self:_add_text(self._right_content, "saved_path", path_text, 14, 88, self._right_content:w() - 28, 46, UI_SMALL_FONT_SIZE, UI.text)
    self:_add_text(self._right_content, "saved_type", string.upper(safe_type_name(changed)) .. (entry.enabled == false and "  |  DISABLED" or "  |  ENABLED"), 14, 134, self._right_content:w() - 28, 22, UI_SMALL_FONT_SIZE, entry.enabled == false and UI.warning or UI.green)
    self:_add_text(self._right_content, "saved_changed_label", "SAVED VALUE", 14, 172, self._right_content:w() - 28, 20, UI_SMALL_FONT_SIZE, UI.muted)
    self:_add_text(self._right_content, "saved_changed_value", self:_value_summary(changed), 14, 192, self._right_content:w() - 28, 34, UI_SMALL_FONT_SIZE, UI.text)
    self:_add_text(self._right_content, "saved_default_label", "ORIGINAL / DEFAULT VALUE", 14, 238, self._right_content:w() - 28, 20, UI_SMALL_FONT_SIZE, UI.muted)
    self:_add_text(self._right_content, "saved_default_value", self:_value_summary(default_value), 14, 258, self._right_content:w() - 28, 34, UI_SMALL_FONT_SIZE, UI.green)

    local button_y = self._right_content:h() - 138
    self:_add_button(self._right_content, entry.enabled == false and "ENABLE OVERRIDE" or "DISABLE OVERRIDE", 14, button_y, self._right_content:w() - 28, 32, "toggle_saved_enabled", id, entry.enabled == false and Color("245247") or Color("554622"))
    self:_add_button(self._right_content, "OPEN LOCATION", 14, button_y + 40, math.floor((self._right_content:w() - 36) / 2), 34, "open_saved", id)
    self:_add_button(self._right_content, "REVERT TO DEFAULT", 22 + math.floor((self._right_content:w() - 36) / 2), button_y + 40, math.floor((self._right_content:w() - 36) / 2), 34, "revert_saved", id, Color("56343A"))
    for i = saved_action_start, #self._actions do self._editor_actions[#self._editor_actions + 1] = self._actions[i] end
    self._editor_input.panel:hide()
    self._status_text = self:_add_text(self._right_content, "status", self._save_status, 10, self._right_content:h() - 28, self._right_content:w() - 20, 20, UI_SMALL_FONT_SIZE, UI.green)
end

function TweakdataListGui:_draw_table_inspector(value)
    self._editor_input.panel:hide()
    self:_add_text(self._right_content, "table_inspector_title", "TABLE INSPECTOR", 14, 12, self._right_content:w() - 28, 28, UI_MEDIUM_FONT_SIZE, UI.accent)

    local key = self._selected_key
    local path = path_to_string(self._table_path) .. path_key_to_string(key)
    self:_add_text(self._right_content, "table_inspector_path", path, 14, 43, self._right_content:w() - 28, 24, UI_SMALL_FONT_SIZE, UI.text)
    self:_add_text(self._right_content, "table_inspector_count", tdb_format("%s ENTRIES", tostring(count_items(value))), 14, 69, self._right_content:w() - 28, 22, UI_SMALL_FONT_SIZE, UI.warning)
    self:_add_button(self._right_content, "<", 14, 92, 34, 25, "type_prev")
    self:_add_text(self._right_content, "table_type_label", "VALUE TYPE: TABLE  (USE ARROWS TO CHANGE)", 54, 92, self._right_content:w() - 108, 25, UI_SMALL_FONT_SIZE, UI.warning, "center")
    self:_add_button(self._right_content, ">", self._right_content:w() - 48, 92, 34, 25, "type_next")
    self:_add_text(self._right_content, "table_inspector_hint", "Single-click selects  |  Double-click opens", 14, 119, self._right_content:w() - 28, 22, UI_SMALL_FONT_SIZE, UI.muted)

    local keys = {}
    for child_key in pairs(value) do keys[#keys + 1] = child_key end
    table.sort(keys, key_less)
    local selected_table_path = append_path(self._table_path, key)

    local start_y = 148
    local row_h = 26
    local footer_h = 70
    local rows_per_page = math.max(1, math.floor((self._right_content:h() - start_y - footer_h) / row_h))
    local pages = math.max(1, math.ceil(#keys / rows_per_page))
    self._inspector_page = math.max(1, math.min(self._inspector_page or 1, pages))
    local first = (self._inspector_page - 1) * rows_per_page + 1
    local last = math.min(#keys, first + rows_per_page - 1)
    local shown = math.max(0, last - first + 1)
    local key_w = math.floor((self._right_content:w() - 28) * 0.42)

    for visible_index = 1, shown do
        local child_key = keys[first + visible_index - 1]
        local child_path = append_path(selected_table_path, child_key)
        local child_value = self:digest_value_reveal(rawget(value, child_key), child_path)
        local child_kind = safe_type_name(child_value)
        local y = start_y + (visible_index - 1) * row_h
        local bg = self._right_content:panel({ x = 14, y = y, w = self._right_content:w() - 28, h = row_h - 1, layer = 8 })
        bg:rect({ color = visible_index % 2 == 0 and UI.panel_alt or UI.panel, alpha = 1, layer = -1 })
        local key_text = key_display_text(child_key)
        self:_add_text(bg, "child_key_" .. tostring(visible_index), key_text, 7, 0, key_w - 10, row_h - 1, UI_SMALL_FONT_SIZE, UI.text)
        local summary = self:_value_summary(child_value)
        self:_add_text(bg, "child_value_" .. tostring(visible_index), summary, key_w, 0, bg:w() - key_w - 7, row_h - 1, UI_SMALL_FONT_SIZE, self:_kind_color(child_kind), "right")
    end

    if #keys == 0 then
        self:_add_text(self._right_content, "table_inspector_empty", "This table is empty.", 14, start_y, self._right_content:w() - 28, 24, UI_SMALL_FONT_SIZE, UI.muted)
    end

    if pages > 1 then
        local footer_y = self._right_content:h() - 62
        self:_add_button(self._right_content, "PREV", 14, footer_y, 76, 26, "inspector_page", -1)
        self:_add_text(self._right_content, "table_inspector_page", string.format(tdb_tr("%s-%s OF %s  |  PAGE %s/%s"), tostring(first), tostring(last), tostring(#keys), tostring(self._inspector_page), tostring(pages)), 96, footer_y, self._right_content:w() - 192, 26, UI_SMALL_FONT_SIZE, UI.muted, "center")
        self:_add_button(self._right_content, "NEXT", self._right_content:w() - 90, footer_y, 76, 26, "inspector_page", 1)
    else
        self:_add_text(self._right_content, "table_inspector_page", tdb_format("%s ENTRIES", tostring(#keys)), 14, self._right_content:h() - 62, self._right_content:w() - 28, 24, UI_SMALL_FONT_SIZE, UI.muted)
    end

    self._status_text = self:_add_text(self._right_content, "status", self._save_status, 10, self._right_content:h() - 28, self._right_content:w() - 20, 20, UI_SMALL_FONT_SIZE, UI.green)
end

function TweakdataListGui:_draw_inspector()
    if not alive(self._right_panel) or not alive(self._right_content) then return end
    self._right_content:clear()
    self._color_preview_rect = nil
    self._color_sliders = nil
    self._actions = {}
    for i = 1, #(self._top_actions or {}) do self._actions[#self._actions + 1] = self._top_actions[i] end
    for i = 1, #(self._breadcrumb_actions or {}) do self._actions[#self._actions + 1] = self._breadcrumb_actions[i] end
    for i = 1, #(self._page_actions or {}) do self._actions[#self._actions + 1] = self._page_actions[i] end
    self._editor_actions = {}
    local editor_action_start = #self._actions + 1
    self._right_content:rect({ color = UI.panel, alpha = 0.97, layer = -1 })
    self._right_content:rect({ color = UI.border, h = 2, layer = 1 })

    if self._show_saved then
        self:_draw_saved_inspector(editor_action_start)
        return
    end

    -- Keep the persistent editor input alive: it owns keyboard focus and is layered
    -- separately from the panel content that is rebuilt on selection changes.
    if not self._selected_key then
        self._editor_input.panel:hide()
        self:_add_text(self._right_content, "inspector_title", "VALUE INSPECTOR", 14, 12, self._right_content:w() - 28, 28, UI_MEDIUM_FONT_SIZE, UI.accent)
        self:_add_text(self._right_content, "empty_hint", "Select a value or table from the list.\nSingle-click a table to preview it; double-click to open it.", 18, 66, self._right_content:w() - 36, 90, UI_SMALL_FONT_SIZE, UI.muted)
        self._status_text = self:_add_text(self._right_content, "status", self._save_status, 10, self._right_content:h() - 28, self._right_content:w() - 20, 20, UI_SMALL_FONT_SIZE, UI.green)
        return
    end

    local value = self:_current_value(self._selected_key)
    if type(value) == "table" and (not self._draft or self._draft.kind == "table") then
        self:_draw_table_inspector(value)
        for i = editor_action_start, #self._actions do
            self._editor_actions[#self._editor_actions + 1] = self._actions[i]
        end
        return
    end
    self:_add_text(self._right_content, "inspector_title", "VALUE INSPECTOR", 14, 12, self._right_content:w() - 28, 28, UI_MEDIUM_FONT_SIZE, UI.accent)
    local draft = self._draft or self:_make_draft(value)
    local editable = draft.kind == "nil" or draft.kind == "table" or draft.kind == "number" or draft.kind == "string" or draft.kind == "boolean" or draft.kind == "Color" or draft.kind == "Vector3" or draft.kind == "Rotation"
    self:_add_text(self._right_content, "selected_name", key_display_text(self._selected_key), 14, 44, self._right_content:w() - 28, 30, UI_MEDIUM_FONT_SIZE, UI.text)
    self:_add_text(self._right_content, "type_label", tdb_format("ORIGINAL: %s", string.upper(self._original_kind or draft.kind)), 14, 74, self._right_content:w() - 28, 22, UI_SMALL_FONT_SIZE, self:_kind_color(self._original_kind or draft.kind))

    local type_y = 98
    self:_add_button(self._right_content, "<", 14, type_y, 34, 26, "type_prev")
    self:_add_text(self._right_content, "target_type", tdb_format("VALUE TYPE: %s", string.upper(draft.kind)), 54, type_y, self._right_content:w() - 108, 26, UI_SMALL_FONT_SIZE, self._draft.kind ~= self._original_kind and UI.warning or UI.text, "center")
    self:_add_button(self._right_content, ">", self._right_content:w() - 48, type_y, 34, 26, "type_next")

    local y = 134
    local field_h = 32
    local field_gap = 7
    local field_w = self._right_content:w() - 28
    local x = 14

    local function add_field(label, field, field_value)
        self:_add_field(self._right_content, label, field_value, x, y, field_w, field_h, field, self._active_field == field)
        y = y + field_h + field_gap
    end

    if draft.kind == "nil" then
        self:_add_text(self._right_content, "nil_hint", "This key will be removed (set to nil) when applied.", 14, y, field_w, 44, UI_SMALL_FONT_SIZE, UI.warning)
        y = y + 48
    elseif draft.kind == "table" then
        self:_add_text(self._right_content, "table_hint", "An empty Lua table will replace the current value.", 14, y, field_w, 44, UI_SMALL_FONT_SIZE, UI.warning)
        y = y + 48
    elseif draft.kind == "number" then
        add_field("NUMBER", "value", number_text(draft.value))
        self:_add_text(self._right_content, "hint", "Click the value, type a number, then Apply.", 14, y + 2, field_w, 24, UI_SMALL_FONT_SIZE, UI.muted)
    elseif draft.kind == "string" then
        add_field("STRING", "value", draft.value)
        self:_add_text(self._right_content, "hint", "Click the value to edit its text.", 14, y + 2, field_w, 24, UI_SMALL_FONT_SIZE, UI.muted)
    elseif draft.kind == "boolean" then
        self:_add_text(self._right_content, "bool_label", "BOOLEAN VALUE", 14, y, field_w, 24, UI_SMALL_FONT_SIZE, UI.muted)
        y = y + 30
        self:_add_button(self._right_content, draft.value and "TRUE  [ON]" or "FALSE  [OFF]", 14, y, field_w, 38, "toggle_boolean", nil, draft.value and Color("245247") or Color("56343A"))
        y = y + 48
    elseif draft.kind == "Color" then
        local preview = self._right_content:panel({ x = 14, y = y, w = field_w, h = 34, layer = 10 })
        self._color_preview_rect = preview:rect({ color = make_color(draft.r, draft.g, draft.b, draft.a), alpha = 1, layer = 0 })
        preview:rect({ color = UI.border, alpha = 0, layer = 2 })
        self:_add_text(self._right_content, "preview_label", "COLOR MIXER  |  RGBA SLIDERS", 14, y + 36, field_w, 20, UI_SMALL_FONT_SIZE, UI.muted)
        self._color_sliders = {}
        y = y + 58
        local function add_slider(label, field)
            local row = self._right_content:panel({ x = 14, y = y, w = field_w, h = 28, layer = 12 })
            self:_add_text(row, "slider_label", label, 0, 0, 56, 26, UI_SMALL_FONT_SIZE, UI.text)
            local track = row:panel({ x = 62, y = 8, w = field_w - 110, h = 12, layer = 3 })
            track:rect({ color = UI.border, alpha = 1, layer = -1 })
            local fraction = math.max(0, math.min(1, tonumber(draft[field]) or 0))
            local fill = track:panel({ x = 0, y = 0, w = math.max(1, track:w() * fraction), h = track:h(), layer = 1 })
            fill:rect({ color = field == "r" and Color("E56B6F") or field == "g" and Color("6CCB87") or field == "b" and Color("6AADEB") or Color("D3DCE5"), alpha = 1, layer = -1 })
            local knob = track:panel({ x = math.max(0, track:w() * fraction - 4), y = -3, w = 8, h = 18, layer = 5 })
            knob:rect({ color = UI.text, alpha = 1, layer = -1 })
            local value_label = self:_add_text(row, "slider_value", string.format("%d", math.floor(fraction * 255 + 0.5)), field_w - 43, 0, 43, 26, UI_SMALL_FONT_SIZE, UI.muted, "right")
            local slider_data = { field = field, track = track, fill = fill, knob = knob, value_label = value_label }
            self._color_sliders[field] = slider_data
            self._actions[#self._actions + 1] = { panel = row, action = "color_slider", data = slider_data }
            y = y + 30
        end
        add_slider("RED", "r")
        add_slider("GREEN", "g")
        add_slider("BLUE", "b")
        add_slider("ALPHA", "a")
        local palette_w = math.floor((field_w - 5 * 5) / 6)
        for i = 1, #PALETTE do
            local swatch = PALETTE[i]
            local col = (i - 1) % 6
            local row = math.floor((i - 1) / 6)
            local sw = self._right_content:panel({ x = 14 + col * (palette_w + 5), y = y + row * 24, w = palette_w, h = 19, layer = 15 })
            sw:rect({ color = Color(swatch[2], swatch[3], swatch[4]), alpha = 1, layer = -1 })
            self._actions[#self._actions + 1] = { panel = sw, action = "palette", data = swatch }
        end
        y = y + 50
    elseif draft.kind == "Vector3" then
        self:_add_text(self._right_content, "coord_hint", "VECTOR3 - POSITION / COORDINATES", 14, y, field_w, 24, UI_SMALL_FONT_SIZE, UI.muted)
        y = y + 30
        add_field("X", "x", number_text(draft.x))
        add_field("Y", "y", number_text(draft.y))
        add_field("Z", "z", number_text(draft.z))
    elseif draft.kind == "Rotation" then
        self:_add_text(self._right_content, "rotation_hint", "ROTATION - DEGREES", 14, y, field_w, 24, UI_SMALL_FONT_SIZE, UI.muted)
        y = y + 30
        add_field("YAW", "yaw", number_text(draft.yaw))
        add_field("PITCH", "pitch", number_text(draft.pitch))
        add_field("ROLL", "roll", number_text(draft.roll))
    else
        self:_add_text(self._right_content, "unsupported", "This native type cannot be constructed safely. Choose another value type above.", 14, y, field_w, 50, UI_SMALL_FONT_SIZE, UI.warning)
    end

    if editable then
        local button_y = self._right_content:h() - 98
        self:_add_button(self._right_content, "APPLY", 14, button_y, math.floor((field_w - 8) / 2), 34, "apply", nil, Color("245247"))
        self:_add_button(self._right_content, "CANCEL", 22 + math.floor((field_w - 8) / 2), button_y, math.floor((field_w - 8) / 2), 34, "cancel", nil, Color("49353A"))
        local uses_text_input = draft.kind == "number" or draft.kind == "string" or
                                draft.kind == "Vector3" or draft.kind == "Rotation"
        if uses_text_input and self._active_field then
            self._editor_input.panel:set_visible(true)
            self._editor_input.panel:set_layer(60)
            self._editor_input.panel:set_w(self._right_panel:w() - 20)
            self._editor_input.panel:set_x(10)
            self._editor_input.panel:set_y(self._right_panel:h() - 58)
        else
            self._editor_input.panel:hide()
        end
    else
        self._editor_input.panel:hide()
    end
    self._status_text = self:_add_text(self._right_content, "status", self._save_status, 10, self._right_content:h() - 28, self._right_content:w() - 20, 20, UI_SMALL_FONT_SIZE, UI.green)
    for i = editor_action_start, #self._actions do
        self._editor_actions[#self._editor_actions + 1] = self._actions[i]
    end
end

function TweakdataListGui:_find_action(x, y)
    for i = #self._actions, 1, -1 do
        local item = self._actions[i]
        if item.panel and alive(item.panel) and item.panel:inside(x, y) then return item end
    end
    return nil
end

function TweakdataListGui:_find_row(x, y)
    for i = 1, #self._row_panels do
        local item = self._row_panels[i]
        if item.panel and alive(item.panel) and item.panel:inside(x, y) then return item end
    end
    return nil
end

function TweakdataListGui:_go_up()
    if self._global_search_active then
        self._global_search_active = false
        self._global_search_stack = nil
        self._global_search_results = {}
        self._global_search_query = ""
        if self._global_searchbox then self:_clear_box(self._global_searchbox) end
    end
    if #self._table_path > 0 then
        table.remove(self._table_path)
        self:open_tweak_table(self:table_to_browse())
    end
end

function TweakdataListGui:_go_root()
    self._global_search_active = false
    self._global_search_stack = nil
    self._global_search_results = {}
    self._global_search_query = ""
    if self._global_searchbox then self:_clear_box(self._global_searchbox) end
    self._table_path = {}
    self:open_tweak_table(tweak_data)
end

function TweakdataListGui:_handle_action(action)
    local data = action.data
    if action.action == "root" then
        self:_go_root()
    elseif action.action == "up" then
        self:_go_up()
    elseif action.action == "saved_manager" then
        self:_toggle_saved_manager()
    elseif action.action == "esc_back" then
        self:_handle_escape()
    elseif action.action == "breadcrumb" then
        self:_go_to_depth(data)
    elseif action.action == "open_saved" then
        self:_open_saved_change(data)
    elseif action.action == "revert_saved" then
        self:_revert_saved_change(data)
    elseif action.action == "toggle_saved_enabled" then
        self:_toggle_saved_enabled(data)
    elseif action.action == "toggle_all_saved_enabled" then
        self:_toggle_all_saved_enabled()
    elseif action.action == "confirm_type_warning" then
        self:_close_type_warning()
        self:_commit_editor(true)
    elseif action.action == "cancel_type_warning" then
        self:_close_type_warning()
        self:_cancel_editor()
    elseif action.action == "type_prev" then
        self:_cycle_draft_type(-1)
    elseif action.action == "type_next" then
        self:_cycle_draft_type(1)
    elseif action.action == "color_slider" then
        self._drag_slider = data
    elseif action.action == "page" then
        self:_change_list_page(data)
    elseif action.action == "inspector_page" then
        self._inspector_page = math.max(1, (self._inspector_page or 1) + data)
        self:_draw_inspector()
    elseif action.action == "field" then
        self:_activate_field(data)
    elseif action.action == "apply" then
        self:_request_commit_editor()
    elseif action.action == "cancel" then
        self:_cancel_editor()
    elseif action.action == "toggle_boolean" then
        if self._draft and self._draft.kind == "boolean" then
            self._draft.value = not self._draft.value
            self:_draw_inspector()
        end
    elseif action.action == "palette" then
        if self._draft and self._draft.kind == "Color" then
            if self._active_field and not self:_apply_active_field() then return end
            self._draft.r, self._draft.g, self._draft.b = data[2], data[3], data[4]
            self._draft.a = self._draft.a or 1
            self._active_field = nil
            self._editor_open = false
            self:_clear_box(self._editor_input)
            self:_draw_inspector()
        end
    end
end

function TweakdataListGui:_update_color_slider(slider, mouse_x)
    if not slider or not self._draft or self._draft.kind ~= "Color" or not alive(slider.track) then return end
    local left = slider.track.world_x and slider.track:world_x() or slider.track:x()
    local width = math.max(1, slider.track:w())
    local fraction = math.max(0, math.min(1, (mouse_x - left) / width))
    self._draft[slider.field] = fraction
    if alive(slider.fill) then slider.fill:set_w(math.max(1, width * fraction)) end
    if alive(slider.knob) then slider.knob:set_x(math.max(0, width * fraction - slider.knob:w() / 2)) end
    if alive(slider.value_label) then slider.value_label:set_text(string.format("%d", math.floor(fraction * 255 + 0.5))) end
    if self._color_preview_rect and alive(self._color_preview_rect) then
        self._color_preview_rect:set_color(make_color(self._draft.r, self._draft.g, self._draft.b, self._draft.a))
    end
end

function TweakdataListGui:_preview_cursor_item(item)
    if item == nil then return end
    self._cursor_key = item

    if self._global_search_active and not self._show_saved then
        self:_select_global_result(item)
    elseif self._show_saved then
        self._selected_change_id = item
        self._selected_key = nil
        self._selected_table = false
        self:_render_rows()
        self:_draw_inspector()
    else
        local value = rawget(self:table_to_browse(), item)
        if type(value) == "table" then
            self:_select_table(item)
        else
            self:_select_key(item)
        end
    end
end

function TweakdataListGui:_change_list_page(direction)
    local filtered = self:_filtered_keys()
    local page_size = math.max(1, math.floor((self._list_area:h() - 8) / ROW_HEIGHT))
    local pages = math.max(1, math.ceil(#filtered / page_size))
    local old_page = self._page or 1
    self._page = math.max(1, math.min(pages, old_page + direction))

    if #filtered > 0 then
        local first = (self._page - 1) * page_size + 1
        local last = math.min(#filtered, first + page_size - 1)
        if not self._cursor_index or self._cursor_index < first or self._cursor_index > last then
            self._cursor_index = first
            self._cursor_key = filtered[first]
        end
    else
        self._cursor_index = 1
        self._cursor_key = nil
    end

    if self._cursor_key ~= nil then
        self:_preview_cursor_item(self._cursor_key)
    else
        self:_render_rows()
        self:_draw_inspector()
    end
end

function TweakdataListGui:_move_keyboard_cursor(direction)
    local filtered = self:_filtered_keys()
    if #filtered == 0 then return end
    local index = self._cursor_index or 1
    if self._cursor_key ~= nil then
        for i = 1, #filtered do
            if filtered[i] == self._cursor_key then index = i break end
        end
    else
        index = direction > 0 and 0 or 2
    end
    index = math.max(1, math.min(#filtered, index + direction))
    self._cursor_index = index
    self._cursor_key = filtered[index]
    local page_size = math.max(1, math.floor((self._list_area:h() - 8) / ROW_HEIGHT))
    self._page = math.floor((index - 1) / page_size) + 1
    -- Arrow navigation previews immediately. The cursor is the single source
    -- of row highlighting, so the old selection cannot remain highlighted.
    self:_preview_cursor_item(self._cursor_key)
end

function TweakdataListGui:_select_global_result(record)
    if type(record) ~= "table" then return end
    local parent = get_at_path(tweak_data, record.path)
    if type(parent) ~= "table" then return end
    self._table_path = copy_path(record.path)
    self._global_selected_record = record
    self:_refresh_path()
    local value = self:digest_value_reveal(rawget(parent, record.key), append_path(record.path, record.key))
    if type(value) == "table" then
        self:_select_table(record.key)
    else
        self:_select_key(record.key)
    end
    self._global_selected_record = record
    self._cursor_key = record
    self:_render_rows()
end

function TweakdataListGui:_enter_global_result(record)
    if type(record) ~= "table" then return end
    local parent = get_at_path(tweak_data, record.path)
    if type(parent) ~= "table" then return end
    local value = rawget(parent, record.key)
    if type(value) ~= "table" then return end
    self._global_search_active = false
    self._global_search_stack = nil
    self._global_search_results = {}
    self._global_search_query = ""
    self._global_selected_record = nil
    if self._global_searchbox then self:_clear_box(self._global_searchbox) end
    self._table_path = append_path(record.path, record.key)
    self:open_tweak_table(value)
end

function TweakdataListGui:_dispatch_keyboard_action(action)
    local now = browser_time()
    if self._last_keyboard_action == action then
        local elapsed = now - (self._last_keyboard_action_time or 0)
        -- Enter/commit must never execute twice when both the workspace and
        -- MenuInput report one physical key press (otherwise one Enter could
        -- open two nested tables). Directional repeats use a shorter window
        -- so held/repeated arrow keys still feel responsive.
        local duplicate_window = (action == "enter" or action == "commit" or action == "modal_confirm") and 0.18 or 0.06
        if elapsed >= 0 and elapsed <= duplicate_window then return false end
    end
    self._last_keyboard_action = action
    self._last_keyboard_action_time = now

    if action == "up" then
        self:_move_keyboard_cursor(-1)
    elseif action == "down" then
        self:_move_keyboard_cursor(1)
    elseif action == "left" then
        self:_change_list_page(-1)
    elseif action == "right" then
        self:_change_list_page(1)
    elseif action == "enter" then
        self:_select_keyboard_cursor()
    elseif action == "commit" then
        self:_request_commit_editor()
    elseif action == "modal_confirm" then
        self:_close_type_warning()
        self:_commit_editor(true)
    end
    return true
end

function TweakdataListGui:_select_keyboard_cursor()
    local filtered = self:_filtered_keys()
    local key = self._cursor_key
    if key == nil then
        key = filtered[1]
        if key == nil then return end
        self._cursor_key = key
        self._cursor_index = 1
        self._page = 1
        self:_preview_cursor_item(key)
    end

    if self._global_search_active and not self._show_saved then
        local record = key
        local parent = type(record) == "table" and get_at_path(tweak_data, record.path) or nil
        if type(parent) ~= "table" then return end
        local value = rawget(parent, record.key)
        if type(value) == "table" then
            self:_enter_global_result(record)
        else
            local kind = safe_type_name(self:digest_value_reveal(value, append_path(record.path, record.key)))
            if kind == "number" or kind == "string" then
                self:_select_global_result(record)
                self:_activate_field("value")
            elseif kind == "boolean" then
                self:_select_global_result(record)
                self._draft = self._draft or self:_make_draft(value)
                self._draft.value = not self._draft.value
                self:_commit_editor(true)
            else
                self:_select_global_result(record)
            end
        end
        return
    end

    if self._show_saved then
        self:_open_saved_change(key)
        return
    end

    local value = rawget(self:table_to_browse(), key)
    if type(value) == "table" then
        -- The highlighted table is already previewed in the inspector; one
        -- Enter now opens it immediately instead of requiring a second press.
        self._table_path[#self._table_path + 1] = key
        self:open_tweak_table(value)
    else
        local kind = safe_type_name(value)
        if kind == "number" or kind == "string" then
            self:_select_key(key)
            self:_activate_field("value")
        elseif kind == "boolean" then
            self:_select_key(key)
            if self._draft then
                self._draft.value = not self._draft.value
                self:_commit_editor(true)
            end
        else
            self:_select_key(key)
        end
    end
end

function TweakdataListGui:key_press(o, key)
    -- MenuInput.back and the workspace key callback can see the same Escape
    -- press. Consume the second delivery too, otherwise it falls through and
    -- navigates to the parent table after the editor has already been cancelled.
    if key == KEY_ESCAPE and self._escape_consumed_at then
        local elapsed = browser_time() - self._escape_consumed_at
        if elapsed >= 0 and elapsed <= 0.35 then
            self._escape_consumed_at = nil
            return true
        end
        self._escape_consumed_at = nil
    end

    if self._modal_open then
        if key == KEY_ENTER or key == KEY_NUM_ENTER then
            self:_dispatch_keyboard_action("modal_confirm")
            return true
        elseif key == KEY_ESCAPE then
            self._escape_consumed_at = browser_time()
            self:_close_type_warning()
            self:_cancel_editor()
            self:_set_input_focus(nil)
            return true
        end
        return true
    end

    -- Escape belongs to the active editor first. The timestamp latch prevents
    -- the matching MenuInput.back event from navigating after cancellation.
    if self:_editor_has_focus() then
        if key == KEY_ENTER or key == KEY_NUM_ENTER then
            self:_dispatch_keyboard_action("commit")
            return true
        elseif key == KEY_ESCAPE then
            self._escape_consumed_at = browser_time()
            self:_cancel_editor()
            return true
        end
        return
    end

    if self._input_owner == "global_search" or self._input_owner == "search" then
        if key == KEY_ESCAPE then
            self._escape_consumed_at = browser_time()
            self:_set_input_focus(nil)
            return true
        elseif key == KEY_ENTER or key == KEY_NUM_ENTER then
            self:_set_input_focus(nil)
            return true
        end
        return
    end

    if key == KEY_UP then
        self:_dispatch_keyboard_action("up")
        return true
    elseif key == KEY_DOWN then
        self:_dispatch_keyboard_action("down")
        return true
    elseif key == KEY_LEFT then
        self:_dispatch_keyboard_action("left")
        return true
    elseif key == KEY_RIGHT then
        self:_dispatch_keyboard_action("right")
        return true
    elseif key == KEY_ENTER or key == KEY_NUM_ENTER then
        self:_dispatch_keyboard_action("enter")
        return true
    elseif key == KEY_ESCAPE then
        -- Handle Escape here as well as in MenuInput.back: which callback runs
        -- first varies between legacy menu builds. The latch prevents the
        -- second callback from backing out a second time.
        self._escape_consumed_at = browser_time()
        self:_handle_escape()
        return true
    end
end

function TweakdataListGui:mouse_moved(button, x, y)
    if self._modal_open then return true, "link" end
    if self._drag_slider then
        self:_update_color_slider(self._drag_slider, x)
        return true, "link"
    end
    local used, pointer = TweakdataListGui.super.mouse_moved(self, button, x, y)
    if not used and self._global_searchbox and self._global_searchbox.panel:inside(x, y) then
        used, pointer = self._global_searchbox:mouse_moved(button, x, y)
    elseif not used and self._searchbox and self._searchbox.panel:inside(x, y) then
        used, pointer = self._searchbox:mouse_moved(button, x, y)
    elseif not used and self._editor_input and self._active_field and
           self._editor_input.panel:inside(x, y) then
        used, pointer = self._editor_input:mouse_moved(button, x, y)
    end
    if not used then
        local action = self:_find_action(x, y)
        local row = self:_find_row(x, y)
        if action or row then return true, "link" end
    end
    return used, pointer
end

function TweakdataListGui:mouse_pressed(button, x, y)
    if self._modal_open then
        if button == LEFT_MOUSE then
            for i = #self._modal_actions, 1, -1 do
                local item = self._modal_actions[i]
                if item.panel and alive(item.panel) and item.panel:inside(x, y) then
                    self:_handle_action(item)
                    return true
                end
            end
        end
        return true
    end
    -- Decide focus before forwarding the click. The game uses a shared search
    -- input channel, so the inactive box must be disconnected first.
    local global_search_hit = self._global_searchbox and self._global_searchbox.panel:inside(x, y)
    local search_hit = self._searchbox and self._searchbox.panel:inside(x, y)
    local editor_hit = self._editor_input and self._active_field and
                       self._editor_input.panel:inside(x, y)
    if global_search_hit then
        self:_set_input_focus("global_search")
    elseif search_hit then
        self:_set_input_focus("search")
    elseif editor_hit then
        self:_set_input_focus("editor")
    else
        self:_set_input_focus(nil)
    end

    TweakdataListGui.super.mouse_pressed(self, button, x, y)

    if global_search_hit then
        self._global_searchbox:mouse_pressed(button, x, y)
    elseif search_hit then
        self._searchbox:mouse_pressed(button, x, y)
    elseif editor_hit then
        self._editor_input:mouse_pressed(button, x, y)
    end

    if button ~= LEFT_MOUSE then return end

    local action = self:_find_action(x, y)
    if action then
        self._last_table_click = nil
        self:_handle_action(action)
        if action.action == "color_slider" then self:_update_color_slider(action.data, x) end
        return
    end

    local row = self:_find_row(x, y)
    if row then
        if row.global then
            local record = row.key
            local parent = type(record) == "table" and get_at_path(tweak_data, record.path) or nil
            if type(parent) ~= "table" then return end
            local value = rawget(parent, record.key)
            local now = browser_time()
            local click_id = record.full_path or path_with_key(record.path, record.key)
            local previous = self._last_global_click
            local is_double_click = previous and previous.id == click_id and
                (now - previous.time) >= 0 and (now - previous.time) <= 0.45
            self._cursor_key = record
            self._cursor_index = 1
            self:_select_global_result(record)
            if is_double_click then
                self._last_global_click = nil
                if type(value) == "table" then
                    self:_enter_global_result(record)
                elseif safe_type_name(value) == "number" or safe_type_name(value) == "string" then
                    self:_activate_field("value")
                end
            else
                self._last_global_click = { id = click_id, time = now }
            end
            return
        end
        if row.saved then
            self._last_table_click = nil
            self._last_row_click = nil
            self._cursor_key = row.key
            self._cursor_index = 1
            self._selected_change_id = row.key
            self._selected_key = nil
            self:_render_rows()
            self:_draw_inspector()
            return
        end

        local value = rawget(self:table_to_browse(), row.key)
        local now = browser_time()
        local current_path = path_to_string(self._table_path)
        if type(value) == "table" then
            local previous = self._last_table_click
            local is_double_click = previous and previous.key == row.key and previous.path == current_path and
                (now - previous.time) >= 0 and (now - previous.time) <= 0.45
            self._last_row_click = nil
            if is_double_click then
                self._last_table_click = nil
                self._table_path[#self._table_path + 1] = row.key
                self:open_tweak_table(value)
            else
                self._last_table_click = { key = row.key, path = current_path, time = now }
                self:_select_table(row.key)
            end
        else
            local previous = self._last_row_click
            local is_double_click = previous and previous.key == row.key and previous.path == current_path and
                (now - previous.time) >= 0 and (now - previous.time) <= 0.45
            self._last_table_click = nil
            self._last_row_click = { key = row.key, path = current_path, time = now }
            self:_select_key(row.key)
            local kind = safe_type_name(value)
            if is_double_click and (kind == "number" or kind == "string") then
                self:_activate_field("value")
            end
        end
        return
    end

    self._last_table_click = nil
    -- No right-click navigation: all tree movement is explicit via ROOT / UP.
end

function TweakdataListGui:mouse_released(button, x, y)
    self._drag_slider = nil
    local result = TweakdataListGui.super.mouse_released(self, button, x, y)
    return result
end

function TweakdataListGui:mouse_wheel_up(x, y)
    if alive(self._list_area) and self._list_area:inside(x, y) then
        self._page = math.max(1, self._page - 1)
        self:_render_rows()
        return
    end
    if alive(self._right_content) and self._right_content:inside(x, y) and
       self._selected_table and self._draft and self._draft.kind == "table" then
        self._inspector_page = math.max(1, (self._inspector_page or 1) - 1)
        self:_draw_inspector()
    end
end

function TweakdataListGui:mouse_wheel_down(x, y)
    if alive(self._list_area) and self._list_area:inside(x, y) then
        self._page = self._page + 1
        self:_render_rows()
        return
    end
    if alive(self._right_content) and self._right_content:inside(x, y) and
       self._selected_table and self._draft and self._draft.kind == "table" then
        self._inspector_page = (self._inspector_page or 1) + 1
        self:_draw_inspector()
    end
end

-- Hook the actual Press Any Key screen. The class may be loaded before or
-- after this menumanager hook, so install immediately and after PostRequire.
rawset(_G, "__TDB_RUN_STARTUP_SAFETY_CHECK", run_startup_safety_check)

local function install_title_screen_safety_hook()
    local title_class = rawget(_G, "MenuTitlescreenState")
    if type(title_class) ~= "table" or type(title_class.at_enter) ~= "function" then
        return false
    end
    if title_class._tdb_startup_safety_wrapped then return true end

    local original_at_enter = title_class.at_enter
    title_class.at_enter = function(self, ...)
        -- Run before the title screen finishes entering so recovered TweakData
        -- is ready before the user proceeds past Press Any Key.
        local startup_check = rawget(_G, "__TDB_RUN_STARTUP_SAFETY_CHECK")
        if type(startup_check) == "function" then
            local ok, err = pcall(startup_check)
            if not ok then
                log("[TweakData Browser] Startup safety check failed: " .. tostring(err))
            end
        end
        return original_at_enter(self, ...)
    end
    title_class._tdb_startup_safety_wrapped = true
    return true
end

install_clean_shutdown_hooks()
install_title_screen_safety_hook()

Hooks:Add("PostRequireScript", "TweakDataBrowser_TitleScreenSafetyHook", function(script_name)
    if type(script_name) == "string" and script_name:find("lib/states/menutitlescreenstate", 1, true) then
        install_title_screen_safety_hook()
    end
end)

Hooks:Add("MenuManagerInitialize", "TweakDataBrowser_StartupSafetyHooks", function()
    install_clean_shutdown_hooks()
    install_title_screen_safety_hook()
end)

local function show_recovery_warning()
    if not is_recovery_notice_pending() then return end
    local dialog_shown = false
    local function display()
        if managers and managers.system_menu and managers.system_menu.show then
            managers.system_menu:show({
                title = tdb_tr("TweakData Browser Safety Mode"),
                text = tdb_tr("The previous game session ended unexpectedly while saved TweakData overrides were enabled. All saved overrides have been DISABLED as a safety measure. Your edits were kept and can be re-enabled individually in Saved Tweaks."),
                button_list = {
                    { text = tdb_tr("OK"), is_default = true }
                },
                id = "TweakDataBrowserCrashRecovery"
            })
            dialog_shown = true
        else
            log("[TweakData Browser] Safety mode active: all saved overrides were disabled after an unclean exit.")
        end
    end
    local ok = pcall(display)
    if ok and dialog_shown then
        set_recovery_notice_pending(false)
        -- The current run is now acknowledged and armed for future crashes.
        set_safety_state(true)
    elseif not ok then
        log("[TweakData Browser] Could not display crash recovery dialog; will retry on next menu open.")
    end
end

rawset(_G, "__TDB_SHOW_RECOVERY_WARNING", show_recovery_warning)

Hooks:Add("MenuManagerOnOpenMenu", "TweakDataBrowser_ShowCrashRecovery", function(menu_manager, menu_name)
    if is_recovery_notice_pending() and (menu_name == "menu_main" or menu_name == "menu_pause") then
        local show_callback = rawget(_G, "__TDB_SHOW_RECOVERY_WARNING")
        if type(show_callback) == "function" then show_callback() end
    end
end)

-- MenuInput may not exist yet when this hook file is first evaluated on
-- every PAYDAY 2 build. Install the back interceptor lazily at initialization
-- and again when the browser component is created.
install_menu_input_back_hook = function()
    if not MenuInput or type(MenuInput.back) ~= "function" then return false end
    if MenuInput._tweakdata_browser_back_wrapped then return true end

    local original_menu_input_back = MenuInput.back
    MenuInput.back = function(input, ...)
        local browser = TweakDataBrowser_Instance
        if browser and browser._tweak_panel and alive(browser._tweak_panel) then
            local now = browser_time()
            if browser._escape_consumed_at then
                local elapsed = now - browser._escape_consumed_at
                if elapsed >= 0 and elapsed <= 0.35 then
                    browser._escape_consumed_at = nil
                    return true
                end
                browser._escape_consumed_at = nil
            end

            if browser._modal_open then
                browser._escape_consumed_at = now
                browser:_close_type_warning()
                browser:_cancel_editor()
                browser:_set_input_focus(nil)
                return true
            elseif browser:_editor_has_focus() then
                browser._escape_consumed_at = now
                browser:_cancel_editor()
                return true
            elseif browser._input_owner == "global_search" or browser._input_owner == "search" then
                browser._escape_consumed_at = now
                browser:_set_input_focus(nil)
                return true
            elseif browser._show_saved then
                browser._escape_consumed_at = now
                browser:_toggle_saved_manager()
                return true
            elseif browser._table_path and #browser._table_path > 0 then
                browser._escape_consumed_at = now
                browser:_go_up()
                return true
            end
            -- Mark this Escape as consumed before leaving the component. If
            -- the workspace callback receives the same key afterwards, it
            -- must not issue a second menu-back action.
            browser._escape_consumed_at = now
            TweakDataBrowser_Instance = nil
        end
        return original_menu_input_back(input, ...)
    end

    MenuInput._tweakdata_browser_back_wrapped = true

    -- Some legacy menu versions route navigation through MenuInput methods
    -- instead of workspace key events. Wrap those methods when present. The
    -- dispatcher's short de-duplication window prevents double movement if
    -- both routes receive the same physical key press.
    local routed_methods = {
        up = "up", down = "down", left = "left", right = "right",
        move_up = "up", move_down = "down", move_left = "left", move_right = "right",
        confirm = "enter", accept = "enter", enter = "enter"
    }
    MenuInput._tweakdata_browser_nav_originals = MenuInput._tweakdata_browser_nav_originals or {}
    for method_name, action_name in pairs(routed_methods) do
        local marker = "_tweakdata_browser_wrapped_" .. method_name
        if type(MenuInput[method_name]) == "function" and not MenuInput[marker] then
            local original = MenuInput[method_name]
            MenuInput._tweakdata_browser_nav_originals[method_name] = original
            MenuInput[method_name] = function(input, ...)
                local browser = TweakDataBrowser_Instance
                if browser and browser._tweak_panel and alive(browser._tweak_panel) and not browser._modal_open then
                    if action_name == "enter" and browser:_editor_has_focus() then
                        browser:_dispatch_keyboard_action("commit")
                        return true
                    end
                    local text_box_owns_input = browser._input_owner == "search" or
                                                browser._input_owner == "global_search" or
                                                browser._input_owner == "editor"
                    if not text_box_owns_input and not browser._active_field then
                        browser:_dispatch_keyboard_action(action_name)
                        return true
                    end
                elseif browser and browser._tweak_panel and alive(browser._tweak_panel) and browser._modal_open and action_name == "enter" then
                    browser:_dispatch_keyboard_action("modal_confirm")
                    return true
                end
                return original(input, ...)
            end
            MenuInput[marker] = true
        end
    end
    return true
end

if Hooks then
    Hooks:Add("MenuManagerInitialize", "TweakDataBrowser_InstallMenuInputBack", function()
        install_menu_input_back_hook()
    end)
end
install_menu_input_back_hook()

Hooks:Add("CoreMenuData.LoadDataMenu", "TweakDataBrowser_LoadDataMenu", function(menu_id, menu)
    if menu_id == "start_menu" or menu_id == "pause_menu" then
        table.insert(menu, {
            ["_meta"] = "node",
            ["name"] = "tweakdata_browser",
            ["menu_components"] = "open_tweakdata_browser",
            ["back_callback"] = "perform_blt_save",
            ["no_item_parent"] = true,
            ["no_menu_wrapper"] = true,
            ["scene_state"] = menu_id == "start_menu" and "blackmarket_item" or nil,
            [1] = { ["_meta"] = "default_item", ["name"] = "back" }
        })
    end
end)

Hooks:Add("MenuManagerBuildCustomMenus", "TweakDataBrowser_AddMenuItems", function(_, nodes)
    MenuHelper:AddMenuItem(nodes.main, "tweakdata_browser", "menu_tweakdata_browser", "", "divider_test2", "after")
    MenuHelper:AddMenuItem(nodes.pause, "tweakdata_browser", "menu_tweakdata_browser", "", "edit_game_settings", "after")
    MenuHelper:AddMenuItem(nodes.lobby, "tweakdata_browser", "menu_tweakdata_browser", "", "edit_game_settings", "after")
end)

MenuHelper:AddComponent("open_tweakdata_browser", TweakdataListGui)
