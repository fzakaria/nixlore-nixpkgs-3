From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: update from CRAN state at 2015-04-16T11:23:00+0100
Date: Thu, 16 Apr 2015 09:26:36 +0000
Message-ID: <7411.patch.0ce87535c777@nixpkgs.nixlore.dev>
In-Reply-To: <7411@nixpkgs.nixlore.dev>
References: <7411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7411/commits/0ce87535c777e3db1555eaa123026c399c2a59a2
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 693 +++++++++++--------
 pkgs/development/r-modules/default.nix       |   2 -
 2 files changed, 398 insertions(+), 297 deletions(-)

[nixlore: this patch is 398721 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0ce87535c777e3db1555eaa123026c399c2a59a2.patch
