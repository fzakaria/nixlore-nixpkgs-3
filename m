From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darcs build broken by sandi update
Date: Fri, 15 Feb 2019 16:49:55 +0000
Message-ID: <55840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55840
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`darcs` no longer compiles in Nixpkgs `master`, because the package set has updated to the latest version of `sandi`. The package is now at 0.5, but `darcs` supports only 0.4.x: https://hydra.nixos.org/job/nixpkgs/haskell-updates/darcs.x86_64-linux.

@hsenag, is there any chance that simply relaxing the constraint in `darcs`'s Cabal file solves this issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55840
