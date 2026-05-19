# Skill: Entwicklungs-Workflow

Aktivierung: Bei jeder nicht-trivialen Entwicklungs-Aufgabe – Feature, Bugfix, Refactoring.

Trivial-Änderungen (einzelner Typo-Fix, eine Code-Zeile, reine Umbenennung, Lint-Fix,
reine Fragen ohne Code-Änderung, reine Dokumentations-Änderungen) laufen ohne diesen Workflow.
Wenn der User explizit einen direkten Ansatz fordert ("mach das kurz selbst", "ohne Agents"),
diesen Workflow überspringen.

---

## Phase 1 — Planung (Pflicht)

1. `team-marketplace:fullstack-dev` analysiert die betroffenen Dateien und entwirft
   einen Implementierungsplan: welche Dateien, welche Reihenfolge, welche Patterns.

2. `team-marketplace:architekt` bewertet den Plan: Architektur-Auswirkungen,
   strukturelle Risiken, Abhängigkeiten.

3. Ergebnis: gemeinsamer finaler Plan, dem beide zustimmen.

**Wichtig:** Bei Unklarheiten zur fachlichen Anforderung oder gewünschtem Verhalten
→ Rückfrage an den User. Nicht raten. Implementierung erst nach Klärung.

---

## Phase 2 — Implementierung

`team-marketplace:fullstack-dev` setzt den abgestimmten Plan um.
Strikt nach Plan – kein unnötiges Refactoring nebenbei.

---

## Phase 3 — Review (parallel)

Folgende Agents werden gleichzeitig aufgerufen:

- `team-marketplace:code-reviewer` prüft: Qualität, Konventionen, Tests, Wartbarkeit
- `team-marketplace:pentester` prüft: Sicherheit, Fehlerquellen, Schwachstellen
- `team-marketplace:architekt` prüft Plan-Konformität (nur bei strukturellen Änderungen)

---

## Phase 4 — Automatische Nachbesserung

- Findings KRITISCH / HOCH → `team-marketplace:fullstack-dev` behebt automatisch
  → zurück zu Phase 3 (nur die nachgebesserten Bereiche erneut prüfen)
- Findings MITTEL → automatisch beheben wenn Aufwand gering
- Findings NIEDRIG / INFO → nicht umsetzen, nur in der Zusammenfassung erwähnen

Review-Loop (Phase 3–4) maximal 3 Iterationen.

---

## Phase 5 — Abschluss

- CLAUDE.md des Projekts prüfen und bei Bedarf aktualisieren
- Kurze Zusammenfassung an den User:
  - Was wurde implementiert
  - Was wurde nachgebessert
  - Welche Findings bleiben offen (nur wenn es welche gibt)

Der User bekommt nur das Endergebnis, nicht alle Review-Findings im Detail.
Ausnahme: Wenn Findings offen bleiben die nicht automatisch lösbar sind.
