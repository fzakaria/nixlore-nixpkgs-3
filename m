From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 input broke
Date: Mon, 30 Jan 2017 09:34:15 +0000
Message-ID: <22290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22290
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
between 8a104aa..63f609b1 (current master) my x11-input broke, no easy way to log in/examine (behind a corporate firewall...) 

### Steps to reproduce
nixos-rebuild boot; reboot


## Technical details

* System: (NixOS: 8a104aa)
* Nix version: (1.11.6)
* Nixpkgs version: (17.03.git.63f609b1a4)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22290
