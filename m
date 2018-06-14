From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc 8.4.3 is broken in master
Date: Thu, 14 Jun 2018 18:40:57 +0000
Message-ID: <42033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42033
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.compiler.ghc843` no longer compiles in current versions of `master`: https://hydra.nixos.org/build/75863743.

Ping @Ericson2314. Could it be that 812decd5c1abe497d44d7752fb295b69d6eed100 is incomplete here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42033
