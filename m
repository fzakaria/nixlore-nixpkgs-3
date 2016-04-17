From: "choochootrain" <choochootrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase: 0.8.25 -> 1.0.15
Date: Sun, 17 Apr 2016 06:15:43 +0000
Message-ID: <14773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14773
X-GitHub-Login: choochootrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

keybase nodejs client is deprecated, new client is here: https://github.com/keybase/client/releases
### Steps to reproduce
```
$ nix-env -i keybase
$ keybase --version
```
## Technical details
```
$ nixos-version
16.03.git.e409886 (Emu)

$ nix-env --version)
nix-env (Nix) 1.11.2

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.git.e409886"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14773
