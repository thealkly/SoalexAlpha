# Changelog — Soalex Add-on

Dieses Changelog betrifft nur das HA-Add-on-Artefakt (Container + Manifest).
Repo-weites Changelog: `/CHANGELOG.md`.

## 0.1.192.248

_Alpha vom 05.12.2026 · eb1c0c0 · enthält alles seit Beta 0.1.191_

### Für die nächste Beta beschrieben

#### Behoben

- Ohne Ladestand-Sensor zeigt Soalex dir anstelle der Ladestand-Grenzen, wo du den Sensor für deinen Akku eintragen kannst. <!-- ohne-doku: Hinweis direkt am Gerät, keine eigene Doku-Seite -->
- **Den Akku-Sensor, den Soalex dir in der Einrichtung zum Anlegen vorschlägt, nennt Soalex danach nicht mehr „schlägt Soalex nie vor“.** Hieß dein Gerät zum Beispiel „SolarFlow“ oder trug der neue Sensor von Home Assistant ein „_2“ am Ende, stand an genau diesem Sensor der Hinweis, er passe wohl nicht. Jetzt gilt er als passend. <!-- ohne-doku: Hinweis in der Einrichtung, keine eigene Doku-Seite -->
- **Der Funktionstest scheitert nicht mehr an einem Gerät, dessen Stellwert in Home Assistant nicht auf 0 gehen kann** (zum Beispiel ein Wechselrichter mit Mindestwert 1 W). Bisher setzte Soalex ihn zur Vorbereitung auf 0, Home Assistant lehnte das ab, und der Test endete jedes Mal mit „Die Vorbereitung ist fehlgeschlagen“. Jetzt stellt Soalex einen solchen Wechselrichter vor und nach dem Test auf den kleinsten Wert, den er annimmt (bei eingestellter Mindest-Abgabe auf diese), statt auf 0; der Testwert bleibt nicht stehen. Bei einem Akku, dessen Stellwert nicht auf 0 gehen kann, schreibt Soalex keinen Ruhewert, sondern zeigt nach dem Test einen Hinweis. Lehnt Home Assistant im Funktionstest einen Wert ab, nennt Soalex jetzt den Bereich, den dein Gerät annimmt. <!-- ohne-doku: Hinweis und Fehlertext im Funktionstest, keine eigene Doku-Seite -->

### Behoben

- Korrigiere Akku-Einrichtung und Ladestandsgrenzen

Frühere Versionen: https://github.com/thealkly/SoalexBeta/blob/main/addon/CHANGELOG.md
