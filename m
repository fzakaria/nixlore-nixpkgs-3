From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [NixOS-17.09] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Tue, 10 Oct 2017 12:30:57 +0000
Message-ID: <30277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30277
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a cherry-pick of https://github.com/NixOS/nixpkgs/pull/30166 on `release-17.09`. The test `nix-build nixos/release.nix -A tests.graphite` succeeds.

It would be great if both PRs could be merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30277
base-commit: 9a70d3c28bab51b0b88ec758ab2ebfdd2d08ae49
