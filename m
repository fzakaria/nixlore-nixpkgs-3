From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logisim jar wrapper doesn't support filename args
Date: Wed, 22 Feb 2017 04:18:38 +0000
Message-ID: <23068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23068
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I should be able to type `logisim filename.circ` on the command line and have the application open and load the designated file. Instead it ignores the filename and I have to use **File » Open** from the menu.

I don't have time to fix up a PR at the moment, but thought I'd submit the issue as a "stake in the ground" for myself later or anyone else who gets to it first.

### Steps to reproduce

    nix-env -i logisim
    logisim

(App opens, draw a circuit, save as `filename.circ`)

    logisim filename.circ

## Technical details

* System: 16.09.1698.2da8a5d (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1768.43241e7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23068
