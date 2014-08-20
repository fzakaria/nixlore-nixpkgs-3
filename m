From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move all Haskell packages into a common directory
Date: Wed, 20 Aug 2014 10:57:11 +0000
Message-ID: <3690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3690
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All Haskell-related packages should live underneath `pkgs/development/haskell-modules`, where a "Haskell package" is any package that's built by the `pkgs/build-support/cabal/default.nix` builder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3690
