From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parallel building of haskell projects
Date: Wed, 09 Jul 2014 10:40:13 +0000
Message-ID: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that ghc supports the -j flag, I think we should exploit enableParallelBuilding for haskell packages.
Maybe not very useful for hydra, but very useful when hacking large projects.

Relevant closed bug: https://ghc.haskell.org/trac/ghc/ticket/910

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3220
