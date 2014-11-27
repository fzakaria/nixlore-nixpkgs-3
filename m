From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Hsbencher -- Haskell benchmarking framework
Date: Thu, 27 Nov 2014 15:33:38 +0000
Message-ID: <5156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5156
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the benchmarking framework that we use from a whole bunch of Jenkins-launched testing and benchmarking jobs.  Being able to install it from the binary cache in nix would be fantastic.  (Currently we use cabal sandboxes and so we rebuild this many many times.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5156
base-commit: 48c483a894869424a0c559ab1e67ce1d1842acf3
