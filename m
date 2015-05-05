From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 05 May 2015 10:07:57 +0000
Message-ID: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(descriptions will be updated in-place)
#### Current status
- Most packages build fine: KDE4, some GNOME3 packages, Xfce. Hydra jobsets: http://hydra.nixos.org/jobset/nixos/closure-size http://hydra.nixos.org/jobset/nixpkgs/closure-size
- I'm using NixOS off this (almost) without any problems since October, and there seem to be a few other users.
- Preliminary introduction: http://lipa.ms.mff.cuni.cz/~cunav5am/nix/closure-size-notes.pdf (slightly outdated ATM).
#### Current merge blocker:
- See https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-205014909.
#### Minor stuff (not blocking merge to master)
- linking problems in rare cases https://github.com/NixOS/nixpkgs/issues/12085
- a few icons stopped appearing.
- Darwin seems untested, and many other platforms might have problems.
- Handling of outputs installed by default. Merging PRs: #12653, https://github.com/NixOS/nix/pull/815, and perhaps further improvements.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7701
base-commit: cdc5326a31189d596abfcb30b776de8ba3e65569
