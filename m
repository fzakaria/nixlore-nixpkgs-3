From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldc: 1.17.0 -> 1.18.0
Date: Sat, 02 Nov 2019 09:36:21 +0000
Message-ID: <72556.patch.50f2eb316641@nixpkgs.nixlore.dev>
In-Reply-To: <72556@nixpkgs.nixlore.dev>
References: <72556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72556/commits/50f2eb316641ead541f1e0783e4d21b308d17586
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index 03e6fa82b9d0..8957115196b6 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -2,8 +2,8 @@
 , python, libconfig, lit, gdb, unzip, darwin, bash
 , callPackage, makeWrapper, targetPackages
 , bootstrapVersion ? false
-, version ? "1.17.0"
-, ldcSha256 ? "1aag5jfrng6p4ms0fs90hjbv9bcj3hj8h52r68c3cm6racdajbva"
+, version ? "1.18.0"
+, ldcSha256 ? "0p8m8b7bjx35sq674madp9p055kyvkdj91vpf7244sbm9ld4jsxa"
 }:
 
 let
