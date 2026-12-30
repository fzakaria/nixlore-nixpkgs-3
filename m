From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: nodejs-27.0.0-alpha.0.5.0 -> nodejs-27.0.0-alpha.0.6.0
Date: Wed, 30 Dec 2026 16:44:18 +0000
Message-ID: <609494.patch.24b87decfd50@nixpkgs.nixlore.dev>
In-Reply-To: <609494@nixpkgs.nixlore.dev>
References: <609494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609494/commits/24b87decfd50244fc33ea5272330fdeb1489c6f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1675124400094756a563faa03d9fba35503b0e8)
---
 pkgs/development/web/nodejs/v27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index 968a9e0cb788..f25d21b16824 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.5.0";
-  sha256 = "be7a856767e2846b1ef1021ecf754d5cf39bbe550c6d03b2857f422b4aa69310";
+  version = "27.0.0-alpha.0.6.0";
+  sha256 = "e112c8ab582f96ec9d2f258b1a2286df7cc9ac96428162a244277f493aac2454";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
