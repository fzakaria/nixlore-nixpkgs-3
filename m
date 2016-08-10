From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: standardize multi-versioning suffix pattern in all-packages.nix
Date: Wed, 10 Aug 2016 07:33:21 +0000
Message-ID: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are currently multiple different ways packages with multiple versions in `all-packages.nix` are named.

As this can be is confusing, it would be better to have a common pattern for versions suffixes.

Non exhaustive list:
### packageVVV
- php55
- python33
- perl520
- ghc801
- erlangR18
- gcc49
- jdk7
### package_V_V
- ruby_1_9
- scala_2_11
- ocaml_3_08_0
- guile_2_1
### other patterns
- package-V_x: nodejs-6_x
- packageV_V: lua5_0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17625
