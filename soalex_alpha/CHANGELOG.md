# Changelog — Soalex Add-on

Dieses Changelog betrifft nur das HA-Add-on-Artefakt (Container + Manifest).
Repo-weites Changelog: `/CHANGELOG.md`.

## 0.1.192.263

_Alpha vom 10.12.2026 · 2fde221 · enthält alles seit Beta 0.1.191_

### Neu

- Fein-Takt aus gemessener Sprungantwort, kein fester 10-s-Boden mehr (3.63)
- Günstig laden – eine Frage je Zustand (15.35)

### Behoben

- Halte-Zusage auch bei Start im Lade-Viertel, volle Gutschrift bei groben Ladestand-Sprüngen (SX-A4TX7Q) (günstig laden)
- pausierter Akku gilt nirgends als Störung, stehende Messwerte als „Keine neue Messung seit …" (ui-test)
- Integration 2.0 — Option 1 statt 5 (Migration 030) + Profil „Steuerung durch Home Assistant" (solakon)
- Fehlerberater kennt die zwei neuen Log-Schlüssel von „€ heute“
- € heute ohne Preis bleibt „noch ohne Preis“ trotz Rundungsrest
- Preis des Augenblicks aus dem Kurven-Slot, Viertelstunden-Schnitt, Festpreis und „Dein Haus“ nach Tarifregel
- Fester Strompreis und dynamischer Tarif schließen sich überall aus
- Nachbesserung aus dem Nachtest (Alpha 0.1.192.254) (qa)
- Korrekturen aus dem QA-Audit vom 09.12. (Alpha 0.1.192.253) (qa)
- Wiederhole hängenden Stopp, pausiere Akkus einzeln, lerne Wallbox-Profil nur beim Eintragen neu
- Biete Tasmota-SML-Leistungswert ohne Einheit als Zähler an
- Korrigiere Akku-Einrichtung und Ladestandsgrenzen

Frühere Versionen: https://github.com/thealkly/SoalexBeta/blob/main/addon/CHANGELOG.md
