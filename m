From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ghcHEAD to ghc-8.8
Date: Fri, 25 Jan 2019 10:22:32 +0000
Message-ID: <54569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54569
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This causes a haskell-wide rebuild because of the change in `generic-builder.nix` -- perhaps this should target the staging branch instead?
2. I'm seeing a lot of haddock SIGSEGVs.
3. There's a bunch of overrides for common packages to be made in `ghcHEAD`'s configuration -- I think that's better submitted as a separate PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54569
base-commit: e51f959fc769dd83c320d823f75ec306f7992497
