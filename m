From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure size: network-manager module pulls in nm-applet
Date: Wed, 12 Apr 2017 22:08:52 +0000
Message-ID: <24860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24860
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
What the title says; this brings in both gtk2 and gtk3 along with all the X11 baggage which may not be desired.


### Steps to reproduce
Enable network-manager on a system with no GUI. The rebuild will result in a significantly larger system closure.


## Technical details

- System: 17.03.899.c87abfae79 (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.939.33bd699008"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24860
