From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: nodejs-27.0.0-alpha.0.4.0 -> nodejs-27.0.0-alpha.0.5.0
Date: Wed, 23 Dec 2026 16:13:18 +0000
Message-ID: <606535.patch.29413561c6ed@nixpkgs.nixlore.dev>
In-Reply-To: <606535@nixpkgs.nixlore.dev>
References: <606535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606535/commits/29413561c6ed826250eefa2fc2620b9dbe507808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee62d345883dc7629c4712da2aff02684a9f63b1)
---
 pkgs/development/web/nodejs/v27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index 741367b112f0..968a9e0cb788 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.4.0";
-  sha256 = "50455618dc92a954844acc0a8f8a3424f44940caf6f32206fe84a5a4c16744d9";
+  version = "27.0.0-alpha.0.5.0";
+  sha256 = "be7a856767e2846b1ef1021ecf754d5cf39bbe550c6d03b2857f422b4aa69310";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
