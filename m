From: "itcowed" <itcowed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-ng: (ghcjs) use allex and happy from ghc7101
Date: Thu, 09 Apr 2015 15:08:35 +0000
Message-ID: <7290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7290
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes #7264 (jumping on a suggestion made by @peti)

i have tested this locally and am still able to build all my ghcjs projects. i was previously just setting allex and happy to be ghc7101's in ghcjs.override :P

EDIT: s/ghc7101.override/ghcjs.override/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7290
base-commit: 22a26e4c32037bb9273f4f0531ea831f66866a83
