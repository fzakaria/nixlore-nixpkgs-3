From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] esptool: 2.1 -> 2.2.1
Date: Mon, 26 Feb 2018 04:53:15 +0000
Message-ID: <35633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35633
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/esptool.py -h` got 0 exit code
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/esptool.py --help` got 0 exit code
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/esptool.py version` and found version 2.2.1
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/esptool.py -h` and found version 2.2.1
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/esptool.py --help` and found version 2.2.1
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/.esptool.py-wrapped -h` got 0 exit code
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/.esptool.py-wrapped --help` got 0 exit code
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/.esptool.py-wrapped version` and found version 2.2.1
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/.esptool.py-wrapped -h` and found version 2.2.1
- ran `/nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1/bin/.esptool.py-wrapped --help` and found version 2.2.1
- found 2.2.1 with grep in /nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1
- found 2.2.1 in filename of file in /nix/store/ghmirxp7p1l379v908p8535fb16mqj6c-esptool-2.2.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35633
base-commit: 6d1ee453027da82c0380f0c64225bbe5fc9b3fad
