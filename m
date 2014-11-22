From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] cran-packages: combined packages definition files further
Date: Sat, 22 Nov 2014 02:40:26 +0000
Message-ID: <5078.patch.e08a25030c06@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/e08a25030c0693c3603291ba339a83b595a2bf23
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix  | 6308 ++++++++++++++++-
 .../r-modules/default-overrides.nix           |  877 ---
 pkgs/development/r-modules/default.nix        | 1061 +++
 .../r-modules/generate-cran-packages.R        |   43 +
 pkgs/development/r-modules/generate-sources.R |   43 -
 pkgs/development/r-modules/sources.nix        | 6117 ----------------
 6 files changed, 7220 insertions(+), 7229 deletions(-)
 delete mode 100644 pkgs/development/r-modules/default-overrides.nix
 create mode 100644 pkgs/development/r-modules/default.nix
 create mode 100644 pkgs/development/r-modules/generate-cran-packages.R
 delete mode 100644 pkgs/development/r-modules/generate-sources.R
 delete mode 100644 pkgs/development/r-modules/sources.nix

[nixlore: this patch is 1840166 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default-overrides.nix b/pkgs/development/r-modules/default-overrides.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-cran-packages.R b/pkgs/development/r-modules/generate-cran-packages.R
diff --git a/pkgs/development/r-modules/generate-sources.R b/pkgs/development/r-modules/generate-sources.R
diff --git a/pkgs/development/r-modules/sources.nix b/pkgs/development/r-modules/sources.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e08a25030c0693c3603291ba339a83b595a2bf23.patch
