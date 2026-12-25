From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluebuild: 0.9.42 -> 0.9.44
Date: Fri, 25 Dec 2026 17:33:52 +0000
Message-ID: <607316.patch.e4acf22983a7@nixpkgs.nixlore.dev>
In-Reply-To: <607316@nixpkgs.nixlore.dev>
References: <607316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607316/commits/e4acf22983a7fb9f44d3593f241cd80d1836a598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluebuild/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluebuild/package.nix b/pkgs/by-name/bl/bluebuild/package.nix
index a2e976176fc3..3d24e6c54e65 100644
--- a/pkgs/by-name/bl/bluebuild/package.nix
+++ b/pkgs/by-name/bl/bluebuild/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bluebuild";
-  version = "0.9.42";
+  version = "0.9.44";
 
   __structuredAttrs = true;
 
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "blue-build";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aak/kKlTuv+SMU63s7okejvdCH+aIOHTE2798wTT46s=";
+    hash = "sha256-kAxnRoKIuLZURi2Vkv9ZBkR8vs5DmBpPkjprcuBaToo=";
   };
 
-  cargoHash = "sha256-TSkPhKPnduaOPOyqdxCvaLO+TSAwsyJROaSqO4gF0tM=";
+  cargoHash = "sha256-ekKhmUIcfIv8eKZQwmDy7CjJ2Qp/RvAh/jLm5JZmALk=";
 
   buildFeatures = [ "v1_0_0" ];
 
