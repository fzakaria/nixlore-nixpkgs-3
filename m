From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs bumps: ghcjs, ghcjs-boot, ghcjs-shims, ghcjs-dom
Date: Mon, 05 Oct 2015 04:25:50 +0000
Message-ID: <10234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10234
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catching up with the GHCJS suite. 

Luckily, `ghcjs-dom` had a release to Hackage a couple of days ago, so we are not using a custom unreleased version anymore (still, some overrides in the dependencies are needed to allow it to build both in ghc and ghcjs).  

EDIT: I forgot to mention: this built just fine locally. 

/cc @Ericson2314 @mayhewluke

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10234
base-commit: 61672889f272133fc4c56b49af39521321558407
