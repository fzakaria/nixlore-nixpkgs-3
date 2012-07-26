From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Haskell snap
Date: Thu, 26 Jul 2012 10:41:33 +0000
Message-ID: <73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package haskell-snap with dependencies.

Some of the dependencies are required to be in older versions than the packages in master. This has been accounted for and it built fine locally. cabal2nix was used for the Nix expressions involved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73
base-commit: da63b3d2e7da3e21c4dccefa5bf6c580c1372318
