# Haben über Dokploy

Für eine neue Instanz. In Dokploy ein Projekt anlegen und Docker Compose (kein Stack) aus Git mit Branch dokploy und Pfad ./compose.dokploy.yml wählen. Build-Kontext ist das Repository. Keine öffentliche Domain in Dokploy zuweisen. Automatische Deployments deaktivieren.

## Umgebung
DOMAIN ist der vollständige DNS-Name des Servers im Tailnet ohne Schema, bei abweichendem HTTPS-Port mit Port. Für DB_PASSWORD und APP_PASSWORD jeweils separat openssl rand -hex 24 ausführen. Für AUTH_SECRET, ENCRYPTION_KEY, STORAGE_ENCRYPTION_KEY und RESTIC_PASSWORD jeweils separat openssl rand -base64 32 verwenden. HABEN_SETUP_CODE mit openssl rand -hex 16 erzeugen. Nur im Secret-Speicher und in Dokploy hinterlegen. Separat sichern. Keine produktiven Werte ins Repository schreiben.

## Erststart
Port 18317 auf dem Server auf Verfügbarkeit prüfen. Nach dem Build muss init-role mit 0 enden. Der Dienst legt die eingeschränkte Rolle einmal an und prüft das Passwort. Die App führt Migrationen mit der Eigentümerrolle aus. Zugang nur über Loopback. Vor Änderungen bestehende Tailscale-Serve-Konfiguration prüfen. Bei freiem HTTPS-Port 443 und passender Tailnet-Zugriffskontrolle auf dem Server:

    tailscale serve status
    tailscale serve --bg http://127.0.0.1:18317

Kein Funnel. HTTPS-Adresse mit DOMAIN abgleichen. Konto mit dem Einrichtungscode anlegen. Zugriff aus dem Tailnet prüfen. Vor Echtdaten die Persistenz und eine Wiederherstellung testen.

## Sicherung
Das tägliche Backup liegt standardmäßig auf dem gleichen Host. Externes verschlüsseltes Ziel vor produktiver Nutzung konfigurieren, siehe [Backup](../docs/installation-backup.md). Belegverschlüsselung aktiv, Jahresarchiv-Export im Backup standardmäßig aus. Vor jedem Update im Backup-Container backup.sh ausführen und Sicherung prüfen. Projektname und Volumes beibehalten.
