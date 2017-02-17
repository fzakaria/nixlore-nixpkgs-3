From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackages ignores Applications dir on darwin
Date: Fri, 17 Feb 2017 04:22:39 +0000
Message-ID: <22893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22893
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

emacsWithPackages creates wrappers for everything in `$emacs/bin/`, but on darwin (or whenever `$emacs/Applications/` exists), it should do the same for `$emacs/Applications/Emacs.app/Contents/MacOS/`.

## Technical details

* System: Mac OS X Sierra
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre100898.e63d15f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22893
