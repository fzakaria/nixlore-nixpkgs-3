From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.wai-secure-cookies: Fixed build
Date: Sun, 10 Sep 2017 10:10:53 +0000
Message-ID: <29189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29189
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`wai-secure-cookies`' cabal file requires `cryptonite ==0.24.*, protolude ==0.2.*`. These versions are already packaged, so the derivation just needs to be instructed to use these versions.

###### Things done
`nix-build -A haskellPackages.wai-secure-cookies`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29189
base-commit: dc9c2c7bac65f0138994a05f81b685867a792db5
