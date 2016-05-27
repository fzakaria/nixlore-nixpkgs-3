From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qtox cannot find libQt5OpenGL
Date: Fri, 27 May 2016 08:17:35 +0000
Message-ID: <15744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Qtox refuses to start even on the most recent update of unstable nixos.  Here's what I get when I try to start it:
```
x@y ~ % qtox                                                                         ~
/run/current-system/sw/bin/qtox: error while loading shared libraries: libQt5OpenGL.so.5: cannot open shared object file: No such file or directory
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre84171.6d16979 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre84171.6d16979"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15744
