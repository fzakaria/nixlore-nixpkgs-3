From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: overall update and cleaning default.nix
Date: Mon, 12 Jan 2015 12:55:42 +0000
Message-ID: <5727.patch.4a3be6c787f8@nixpkgs.nixlore.dev>
In-Reply-To: <5727@nixpkgs.nixlore.dev>
References: <5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5727/commits/4a3be6c787f833f2c56ebac73e9ec469c21eb953
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 1870 +++++++++---------
 pkgs/development/r-modules/default.nix       |   34 +-
 2 files changed, 994 insertions(+), 910 deletions(-)

[nixlore: this patch is 800522 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4a3be6c787f833f2c56ebac73e9ec469c21eb953.patch
