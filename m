From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] R: regenerate CRAN packages
Date: Thu, 10 Sep 2015 12:35:12 +0000
Message-ID: <9775.patch.6a9164fb0f5d@nixpkgs.nixlore.dev>
In-Reply-To: <9775@nixpkgs.nixlore.dev>
References: <9775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9775/commits/6a9164fb0f5d7ccf2fb57638ca5b31298778215d
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 1204 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    3 -
 2 files changed, 685 insertions(+), 522 deletions(-)

[nixlore: this patch is 645640 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6a9164fb0f5d7ccf2fb57638ca5b31298778215d.patch
