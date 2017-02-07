From: "frigatefreedom" <frigatefreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation of proprietary software
Date: Tue, 07 Feb 2017 11:31:58 +0000
Message-ID: <22517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22517
X-GitHub-Login: frigatefreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Maybe it's very silly question, but I can't handle it myself.

I'm trying to install ANSYS at my laptop. If just run INSTALL script, it says, that can't find df.

I tried to create FHS environment using example for Android from Wiki (https://nixos.org/wiki/FHS_environments), but installer can't see any software installed at /bin and /usr/bin.

Tried to provide PATH to /usr/bin, but it didn't help.

## Technical details

* System: NixOS: 17.03pre99759.f66d782 (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22517
