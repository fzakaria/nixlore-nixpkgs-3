From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing doesn't work anymore on unstable-small
Date: Sat, 17 Oct 2015 08:05:19 +0000
Message-ID: <10431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10431
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyper@subi:~$ systemctl status syncthing
● syncthing.service - Syncthing service
   Loaded: loaded (/nix/store/gdrl33jqz93nvlby524xaiqg9pbsqss4-unit-syncthing.service/syncthing.service)
   Active: inactive (dead) since Sat 2015-10-17 10:03:27 CEST; 1min 1s ago
  Process: 1011 ExecStart=/nix/store/naijwcnfhg5jzjs13q48q373sqh58pln-go1.4-syncthing-v0.11.25-bin/bin/syncthing -no-browser -home=/home/hyper/Desktop/Syncthing (code=exited, status=2)
 Main PID: 1011 (code=exited, status=2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10431
