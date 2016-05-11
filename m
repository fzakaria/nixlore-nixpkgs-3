From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't reproduce hydra failure for backintime-qt4
Date: Wed, 11 May 2016 05:52:10 +0000
Message-ID: <15379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15379
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra [fails to build backintime-qt4](https://hydra.nixos.org/build/35442715) and I can't reproduce it:
``` shellCommands
$ bash <(curl https://hydra.nixos.org/build/35442715/reproduce)
[...]
/nix/store/0bwsc7axzx4f6spw60rbip06lfdqawn9-backintime-qt4-1.1.12
$ echo $?
0
```
- System: (NixOS: `16.09.git.94ee1b7)
- Nix version: 1.11.2
- Nixpkgs version: 16.09.git.94ee1b7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15379
