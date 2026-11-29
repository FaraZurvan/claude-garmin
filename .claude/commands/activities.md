---
description: Neue Garmin-Aktivitäten abrufen und zusammenfassen
argument-hint: "[Tage | TT.MM.JJJJ | TT.MM.JJJJ-TT.MM.JJJJ]"
allowed-tools: mcp__garmin__get_activities, mcp__garmin__get_recent_load, mcp__garmin__get_running_dynamics, mcp__garmin__get_bike_session, mcp__garmin__get_swim_session, mcp__garmin__get_strength_session, mcp__garmin__get_intervals_session, mcp__garmin__get_mindfulness_session
---

Hole meine neuen Garmin-Aktivitäten.

1. Bestimme den Zeitraum aus dem Argument `$ARGUMENTS`:
   - leer → die letzten 7 Tage
   - eine Zahl (z. B. `14`) → die letzten so vielen Tage
   - ein Datum `TT.MM.JJJJ` (z. B. `1.12.2025`) → alle Aktivitäten seit diesem Datum bis heute
   - ein Bereich `TT.MM.JJJJ-TT.MM.JJJJ` (z. B. `1.12.2025-15.12.2025`) → nur Aktivitäten in diesem Zeitraum (beide Tage inklusive)
   - Ist das Datum ungültig oder liegt es in der Zukunft, sag das und brich ab.

   `mcp__garmin__get_activities` kennt nur `days`. Berechne darum `days` = Anzahl Tage vom Startdatum bis heute (inklusive), rufe das Tool damit auf und filtere das Ergebnis danach auf den gewünschten Zeitraum. Nenne über der Tabelle den Zeitraum, der angezeigt wird.
2. Zeige die Aktivitäten als Tabelle, neueste zuerst, mit den Spalten:
   Datum · Sportart · Dauer (min) · Distanz (km) · Ø HF / Max HF · Pace bzw. Leistung · Training Load · Aerober/Anaerober TE
   Lass Spalten weg, die für keine Aktivität einen Wert haben.
3. Darunter eine kurze Zusammenfassung:
   - Anzahl Aktivitäten, Gesamtdauer und Gesamtdistanz pro Sportart
   - Summe der Training Load
   - 2–3 auffällige Punkte (z. B. neue Bestwerte, ungewöhnlich hohe HF, längste Einheit)
4. Frag am Ende, ob ich eine einzelne Aktivität genauer analysieren möchte (über ihre `activity_id`).

Antworte auf Deutsch und halte dich kurz.
