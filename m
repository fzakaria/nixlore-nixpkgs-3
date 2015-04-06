From: "cwoac" <cwoac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add support for btsync 2.x branch
Date: Mon, 06 Apr 2015 15:34:06 +0000
Message-ID: <7215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7215
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the 2.x branch of bittorrent sync is quite different, so add it as a separate .nix so users can pick.
I've set the default to 1.4, so existing configs will work as before.

I also added the choice to override the sync default storage directory.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7215
base-commit: bed68ea21ea090791a247155f689bab9f7a0c6c8
