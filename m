From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uhc: Use Stackage LTS 4.1 to build UHC
Date: Fri, 29 Jan 2016 17:05:16 +0000
Message-ID: <12674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12674
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UHC release cycle doesn't align nicely with Hackage's constant stream of new package releases. To make maintenance of the Nix UHC package easier, the Stackage LTS package set should be used.

PR tested on Linux Fedora 64bit.

Maybe the UHC build needs to be disabled on Hydra, as it uses Stackage LTS now ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12674
base-commit: 42f1f442e2a4397a1bf7f4a41736892d8aeddafa
