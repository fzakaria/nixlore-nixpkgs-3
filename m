From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hakyll does not configure against pandoc-2.7
Date: Tue, 12 Mar 2019 02:36:50 +0000
Message-ID: <57479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57479
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`hakyll.cabal` depends on `pandoc < 2.7`. Current nixpkgs-unstable contains `pandoc-2.7` as `haskellPackages.pandoc`. Current nixpkgs master has `pandoc-2.5` as `pandoc` and `pandoc-2.7` as `pandoc_2_7`.

Upstream bug for version bound relaxation: https://github.com/jaspervdj/hakyll/issues/693

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57479
