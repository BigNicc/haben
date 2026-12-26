# Haben über Dokploy

Für eine neue Instanz. In Dokploy ein Projekt anlegen und Docker Compose (kein Stack) aus Git mit Branch dokploy und Pfad ./compose.dokploy.yml wählen. Build-Kontext ist das Repository. Zunächst ohne öffentliche Domain starten. Automatische Deployments deaktivieren.

## Umgebung
DOMAIN ist der endgültige DNS-Name für die Anmeldung ohne Schema, bei abweichendem HTTPS-Port mit Port. Für DB_PASSWORD und APP_PASSWORD jeweils separat openssl rand -hex 24 ausführen. Für AUTH_SECRET, ENCRYPTION_KEY, STORAGE_ENCRYPTION_KEY und RESTIC_PASSWORD jeweils separat openssl rand -base64 32 verwenden. HABEN_SETUP_CODE mit openssl rand -hex 16 erzeugen. Nur im Secret-Speicher und in Dokploy hinterlegen. Separat sichern. Keine produktiven Werte ins Repository schreiben.

## Erststart
Port 18317 auf dem Server auf Verfügbarkeit prüfen. Nach dem Build muss init-role mit 0 enden. Der Dienst legt die eingeschränkte Rolle einmal an und prüft das Passwort. Die App führt Migrationen mit der Eigentümerrolle aus. Der Hostport ist an Loopback gebunden.

## HTTPS über Dokploy
DNS des gewünschten Hosts prüfen. Unter Domains den Dienst app wählen, Pfad /, Container-Port 3000, HTTPS und Let's Encrypt aktivieren. Keine weiteren Dienste veröffentlichen. Erneut deployen. Gültiges Zertifikat, Weiterleitung von HTTP auf HTTPS und Erstzugang unter /setup prüfen. Nur bei gültigem HTTPS den Einrichtungscode aus der Dienstumgebung verwenden. Ein einmaliges, zufälliges Passwort aus dem Passwortmanager wählen. Passkey hinzufügen, für die Anmeldung per Passwort eine Authenticator-App aktivieren und Wiederherstellungscodes getrennt sichern. Keine zweite öffentliche Adresse für Passkeys verwenden.

Vor Echtdaten die Persistenz und eine Wiederherstellung testen.

## Sicherung
Das tägliche Backup liegt standardmäßig auf dem gleichen Host. Externes verschlüsseltes Ziel vor produktiver Nutzung konfigurieren, siehe [Backup](../docs/installation-backup.md). Belegverschlüsselung aktiv, Jahresarchiv-Export im Backup standardmäßig aus. Vor jedem Update im Backup-Container backup.sh ausführen und Sicherung prüfen. Projektname und Volumes beibehalten.
