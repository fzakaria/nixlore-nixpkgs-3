From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: Updated according to procedure in README (BROKEN)
Date: Wed, 22 Feb 2017 04:59:43 +0000
Message-ID: <23070.patch.ba59cdc06ccb@nixpkgs.nixlore.dev>
In-Reply-To: <23070@nixpkgs.nixlore.dev>
References: <23070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23070/commits/ba59cdc06ccbc80fbfaf45776c532d1619ae935f
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in the sense that this test does not succeed:

    $ nix-build test-evaluation.nix
    error: attribute ‘BNSP’ missing, at /home/luke/git/nixpkgs/pkgs/development/r-modules/default.nix:83:8
    (use ‘--show-trace’ to show detailed location information)
---
 pkgs/development/r-modules/bioc-packages.nix |  138 +-
 pkgs/development/r-modules/cran-packages.nix | 7462 +++++++++++-------
 2 files changed, 4658 insertions(+), 2942 deletions(-)

[nixlore: this patch is 2017006 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ba59cdc06ccbc80fbfaf45776c532d1619ae935f.patch
