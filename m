From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorrent cannot open library libQt5Widgets.so.5
Date: Thu, 19 May 2016 10:36:43 +0000
Message-ID: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to run `qbittorrent` fails with the following error message:
```
$ qbittorrent
qbittorrent: error while loading shared libraries: libQt5Widgets.so.5: cannot open shared object file: No such file or directory
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
16.09pre83796.d541e0d (Flounder)
```
- Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"16.09pre83796.d541e0d"
```
cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15556
