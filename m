From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.cereal: fix for pre-GHC8
Date: Fri, 29 Jul 2016 17:31:28 +0000
Message-ID: <17367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17367
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See commit message.
Should fix git-annex.

Next step would be to move all packages that deal with this kind of issue from 7.10 overrides to common.
Next step would be to make cabal2nix recognize conditionals.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17367
base-commit: 46134cbca57baf473dd169b0814c676f0bf27f75
