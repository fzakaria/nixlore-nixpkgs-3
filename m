From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flashplayer: 11.2.202.508 -> 11.2.202.521 security
Date: Sun, 04 Oct 2015 03:56:30 +0000
Message-ID: <10220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10220
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several CVEs, listed here:
https://helpx.adobe.com/security/products/flash-player/apsb15-23.html

Tested by installing firefox-wrapper with nix-env and running twitch.tv
and a flash game.

Also add me to maintainers, cause somebody has to do it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10220
base-commit: 2702f01ee91b264e623ed762c34f3f2d390b3987
