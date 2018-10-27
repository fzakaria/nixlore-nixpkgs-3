From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] get nix-writers into nixpkgs
Date: Sat, 27 Oct 2018 17:11:01 +0000
Message-ID: <49290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get https://cgit.krebsco.de/nix-writers/about/ into nixpkgs

feedback is appreciated


stuff which still needs to be done:

- [x] comment all the functions in pkgs/build-support/writers.nix
- [x] unify interface between writeJS, writeC, writeHaskellPackage and writePerl (deps vs dependencies vs libraries)

nice to have:

- [x] writeHaskellPackage dependencies are attributes instead of strings
- [x] writeC dependencies are a list instead of attrset

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49290
base-commit: 551cee25b6751897fe34975ca60ac6636601ed9a
