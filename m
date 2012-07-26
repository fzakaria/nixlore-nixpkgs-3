From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Haskell snap
Date: Thu, 26 Jul 2012 10:49:07 +0000
Message-ID: <74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add haskell-snap package with dependencies.

As it turned out haskell-snap and dependencies are already in master and I just didn't noticed that. But I cannot build haskell-snap-ghc7.4.1 from master. This is fixed in my haskell-snap branch by adding some older packages as dependencies. Testing done: haskell-snap-ghc7.4.1 built locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74
base-commit: da63b3d2e7da3e21c4dccefa5bf6c580c1372318
