From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wifi flakey on 16.09beta
Date: Wed, 07 Sep 2016 22:33:14 +0000
Message-ID: <18410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18410
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

every few hours wifi quits on my machine.  i see this in my logs
```
[ 6945.686202] wlan0: deauthenticating from f4:f2:6d:63:99:2b by local choice (Reason: 3=DEAUTH_LEAVING)
```
i then have to reenable wifi support in network-manager to get it to going again, it reconnects to my network without any problem.  I was running the pkgs.linuxPackages_4_7 on 16.03 before hand. and not having this issue.
### Steps to reproduce

is my wifi card
03:00.0 Network controller: Intel Corporation Wireless 7260 (rev 83)
## Technical details

Linux toadman 4.7.2 #1-NixOS SMP Sat Aug 20 16:11:18 UTC 2016 x86_64 GNU/Linux
16.09beta133.ebe7f35 (Flounder)
nix-env (Nix) 1.11.4
"16.09beta133.ebe7f35"
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18410
