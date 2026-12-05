From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/68] rPackages: update CRAN and BioC
Date: Sat, 05 Dec 2026 20:28:18 +0000
Message-ID: <598093.patch.f05bd02ec7d4@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/f05bd02ec7d451397859763a68aae26dd846dd67
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202818.zcX5BdWg2JcP9YYRSRwFfD1Z0ryEQ72ruD3Lby6xFiQ@z>

---
 .../r-modules/bioc-annotation-packages.json   |   193 +-
 .../r-modules/bioc-experiment-packages.json   |  1904 +-
 pkgs/development/r-modules/bioc-packages.json | 11517 ++++++-----
 pkgs/development/r-modules/cran-packages.json | 17248 ++++++++++------
 4 files changed, 18224 insertions(+), 12638 deletions(-)

[nixlore: this patch is 2829721 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f05bd02ec7d451397859763a68aae26dd846dd67.patch
