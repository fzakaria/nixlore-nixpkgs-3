From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cran-packages: updated sources
Date: Sat, 22 Nov 2014 02:40:24 +0000
Message-ID: <5078.patch.fa8947a4083b@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/fa8947a4083b3a464d3e14e5e6976581b14501e8
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/r-modules/broken-packages.nix |  18 +-
 .../r-modules/default-overrides.nix           |   4 -
 .../r-modules/packages-requireing-x.nix       |  66 ++
 .../packages-with-native-build-inputs.nix     |   1 +
 .../r-modules/patches/dbarts.patch            |  12 -
 .../r-modules/patches/openssl.patch           |  48 +-
 pkgs/development/r-modules/sources.nix        | 950 ++++++++++--------
 7 files changed, 654 insertions(+), 445 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/dbarts.patch

[nixlore: this patch is 532631 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/broken-packages.nix b/pkgs/development/r-modules/broken-packages.nix
diff --git a/pkgs/development/r-modules/default-overrides.nix b/pkgs/development/r-modules/default-overrides.nix
diff --git a/pkgs/development/r-modules/packages-requireing-x.nix b/pkgs/development/r-modules/packages-requireing-x.nix
diff --git a/pkgs/development/r-modules/packages-with-native-build-inputs.nix b/pkgs/development/r-modules/packages-with-native-build-inputs.nix
diff --git a/pkgs/development/r-modules/patches/dbarts.patch b/pkgs/development/r-modules/patches/dbarts.patch
diff --git a/pkgs/development/r-modules/patches/openssl.patch b/pkgs/development/r-modules/patches/openssl.patch
diff --git a/pkgs/development/r-modules/sources.nix b/pkgs/development/r-modules/sources.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fa8947a4083b3a464d3e14e5e6976581b14501e8.patch
