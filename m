From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cabal.mkDerivation: Use defaultMain if no Setup.{l,}hs exists.
Date: Thu, 14 Aug 2014 02:39:18 +0000
Message-ID: <3585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3585
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors the default behaviour of cabal-install for the Simple build type

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3585
base-commit: f65202666c3d7dafa1f451ddd09232feecdfb5ae
