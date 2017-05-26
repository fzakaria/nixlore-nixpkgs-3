From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeAutostartItem Problems
Date: Fri, 26 May 2017 09:02:35 +0000
Message-ID: <26115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26115
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, I tried to makeAutostartItem in KDE, first my code in configuration.nix:
yakuake_autostart = (makeAutostartItem { name = "yakuake"; package = yakuake.unwrapped; srcPrefix = "org.kde.";  });

That generates a yakuake.desktop file in /run/current-system/sw/share/autostart/, but when I start my PC yakuake is not started. Any ideas what I could miss? Does I need to activate something in KDE? 


### Steps to reproduce



## Technical details

* System: 17.09pre107919.760248360c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: nixos-unstable-small
* Sandboxing enabled: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26115
