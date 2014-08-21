From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Bump version of Dwarf Fortress to 40_09. Build graphics library for dwar...
Date: Thu, 21 Aug 2014 01:57:20 +0000
Message-ID: <3703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3703
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...f fortress instead of using provided one for more reliability.

Changed df2014 expression to build libgraphics.so from https://github.com/svenstaro/dwarf_fortress_unfuck. This will hopefully prevent df from crashing on launch (see https://github.com/NixOS/nixpkgs/issues/710 and https://github.com/NixOS/nixpkgs/pull/3357). Also made copying the df data directory to the user's home a default since df 40 does not seem to run without it (see https://github.com/NixOS/nixpkgs/pull/3357).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3703
base-commit: 81ad94ce5106c5ab7f31044b591a6d2b884c02c1
