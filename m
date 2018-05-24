From: "infinity0" <infinity0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc842 needs update to criterion_1_4_1_0
Date: Thu, 24 May 2018 20:50:50 +0000
Message-ID: <41053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41053
X-GitHub-Login: infinity0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master branch, `configuration-hackage2nix.yaml` still says `criterion ==1.3.0.0` but this requires `base-compat (==0.9.*)` and we need 0.10 to work with GHC 8.4.

Sorry for lack of PR for such a trivial issue, but I'm not familiar with Nix syntax and unsure if my changes would affect the other derivations like ghc822 etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41053
