From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_modules/misc/version.nix:_populate_nixosRevision_ba?= =?utf-8?q?sed_on_<nixpkgs/.g=E2=80=A6?=
Date: Sun, 22 May 2016 16:27:26 +0000
Message-ID: <15624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15624
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modules/misc/version.nix:` populate `nixosRevision` based on `<nixpkgs/.git>` when possible

Example:
```
$ nixos-option system.nixosLabel
Value:
"16.09.git.4643ca1"
```
cc @domenkozar @oxij @edolstra @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15624
base-commit: 54f5872f064339d8a5a33a2bedb084a299979a5f
