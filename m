From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayabusa-sec: 4.5.1 -> 4.5.2
Date: Fri, 18 Dec 2026 07:49:07 +0000
Message-ID: <604091.patch.a2537ee94b69@nixpkgs.nixlore.dev>
In-Reply-To: <604091@nixpkgs.nixlore.dev>
References: <604091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604091/commits/a2537ee94b695468a5a9ab7fcffd2691d8df05a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index 5a41583e79bb..09e486939ec5 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -12,18 +12,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa-sec";
-  version = "4.5.1";
+  version = "4.5.2";
 
   src = fetchFromGitHub {
     owner = "Yamato-Security";
     repo = "hayabusa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6TKIBdAmWL1hYMDKn7Xfg5kG2VOz9c2X5VtAPUkGonE=";
+    hash = "sha256-yVM4UL4mEuijLykHRy6OGaBsbojz/iutroSo+vfVs6Y=";
     # Include the hayabusa-rules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-dC7YE/7brf4BsQZtBT7jtfzySOnbkej/W53/QLzwMXA=";
+  cargoHash = "sha256-yLcFDBu4BRQyeGkpKNsmHkuU4Gln9hV8PIWAgY9Zom8=";
 
   nativeBuildInputs = [
     makeWrapper
