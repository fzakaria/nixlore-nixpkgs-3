From: "frozenQueue" <frozenQueue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bsd-games-2.17: monop data files
Date: Wed, 09 Jan 2013 00:37:01 +0000
Message-ID: <251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251
X-GitHub-Login: frozenQueue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, the bsd-games-2.17 package installed an essential data
file for the monop game to ~/.nix-profile/share/games/monop-cards.pck. However, the monop game dies trying to get this file from /usr/share/games/monop-cards.pck. I am running Gentoo amd64 with Nix-2.17 installed to a regular user account, with all packages built from source.

This is in my view a low priority issue; however, since it prevents monop from playing, I thought it would be good to put it in the Issues queue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251
