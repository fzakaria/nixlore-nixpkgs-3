From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KWin cannot find installed scripts
Date: Thu, 16 Feb 2017 23:20:43 +0000
Message-ID: <22886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22886
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `Get New Script...` option for KWin successfully downloads and installs new scripts, but they do not appear in the list of available scripts (so they cannot be enabled).

### Steps to reproduce

`System Settings > Window Management > KWin Scripts > Get New Script...`
Choose a script and install it.

## Technical details

* System: 17.03.git.a6099c0a18 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03.git.a6099c0a18"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22886
