TEKKEN REVOLUTION PRIVATE ONLINE - PATRAS1993 v2.2.4
RPCN DIRECT - 2026-12-05

WERSJE
- Tekken Revolution NPUB31250, aktualizacja gry 01.05.
- RPCS3 0.0.44-20687-118e184e (punkt odniesienia z 2026-12-05).
- RPCN 1.12.1, protokol 34.
- Kod RPCS3 118e184ea067a5c9792b3de1263444214446a145 oraz RPCN 1.12.1 deklaruja protokol 34.
- Zgodnosc protokolu sprawdzona w kodzie; logowanie, eventy i PvP na nowym buildzie wymagaja testu na Windows.
- Brak sztywnej blokady buildu RPCS3. Nie cofamy emulatora.

ARCHITEKTURA
Wlasny RPCN, Tailscale, natywny patch RPCS3.
Brak backendu HTTPS, launchera/hooka TekkenBTB i domen BTB w HOSTS.
Host uzywa RPCN 127.0.0.1. Guest laczy sie bezposrednio z adresem Tailscale hosta, TCP 31313 i UDP 3657.
Oficjalne paczki HOST i GUEST nie zawieraja gry ani emulatora.
HOST zawiera zweryfikowany RPCN 1.12.1. W kodzie zrodlowym nie przechowujemy starego rpcn.exe 1.10.0; Setup pobierze brakujacy RPCN po sprawdzeniu SHA256.

AKTUALIZACJA ISTNIEJACEJ INSTALACJI
1. Zamknij gre i RPCS3. Wykonaj Host\Backup Patras1993.cmd i zatrzymaj HOST.
2. Rozpakuj nowa paczke HOST na dotychczasowa instalacje, NIE kasujac local_rpcn ani host_config.json. Zachowaj baze, cert.pem, key.pem i konfiguracje.
3. Zaktualizuj RPCS3 w dotychczasowym katalogu oficjalnym updaterem (https://rpcs3.net/download). Zachowaj dev_hdd0, config i patches.
4. Uruchom Host\Start Patras1993 Host.cmd. Setup jest potrzebny tylko przy nowej instalacji lub zmianie sciezki.
5. Rozpakuj GUEST na jego dotychczasowa instalacje, zachowujac guest_config.json. Zaktualizuj RPCS3 w dotychczasowym katalogu i uruchom Start Online Guest.cmd.
6. Sprawdz logowanie RPCN, eventy, Private Match i walke HOST-GUEST. Host\Diagnose RPCN Protocol.cmd pokazuje log uzgodnienia protokolu. Host\Test RPCS3 Current.cmd sprawdza srodowisko; PASS nie oznacza potwierdzonego PvP.

NOWA INSTALACJA
HOST: Tailscale -> Host\Setup Patras1993 Host.cmd jako administrator -> Host\Start Patras1993 Host.cmd.
GUEST: Tailscale -> Setup Online Guest.cmd jako administrator -> adres hosta -> konto RPCN na prywatnym serwerze -> Private Match ON.cmd przy zamknietym RPCS3 -> Start Online Guest.cmd.
Nie potrzebujesz publicznego IP ani backendu TCP 443.

PRIVATE MATCH
HP obu graczy nie spada, czas rundy nieskonczony, 5 wygranych rund, do 9 rund, Final Round przy 4:4.
Patche NPUB31250 pozostaly bez zmian. Setup zachowuje istniejacy odmienny patch zarowno na HOST, jak i GUEST.

BACKUP
Host\Backup Patras1993.cmd zachowuje m.in. baze kont RPCN, klucze, ustawienia i dane gry. Backup jest prywatny.
Host\Restore Patras1993.cmd sluzy do odtworzenia kopii.
Nie kasuj bazy, certyfikatow i kluczy przy aktualizacji.

DOSTEPNOSC
Skrypty tekstowe do obslugi klawiatura i NVDA.
