From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] androidStudioPackages.canary: 2026.3.1.1 -> 2026.3.1.4
Date: Thu, 26 Nov 2026 14:41:09 +0000
Message-ID: <593662.patch.f0cec81eeca5@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/f0cec81eeca546e5ad32391f19f432bd7a37978f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144109.-CNLeKzCYqg-NaekLWUKRBTtWOp79brGioaNYtN6R7I@z>

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 5ec2943266c7..42ab244e31df 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -101,15 +101,15 @@ let
     };
   };
   latestVersion = {
-    version = "2026.3.1.1"; # "Android Studio Stingray 1 | 2026.3.1 Canary 1"
+    version = "2026.3.1.4"; # "Android Studio Stingray 1 | 2026.3.1 Canary 4"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-5Edwc+xCQcHCRRcs1RdwpNhwpREtswAxTPsP2/984WA=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.1/android-studio-stingray1-canary1-linux.tar.gz";
+        sha256Hash = "sha256-MkcKH8rvc5BrCbae6RtEbyFpw1rXmpJcoTCrIgG0Mio=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.4/android-studio-stingray1-canary4-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-eFApCXKnGetLhkehdQTGui79LYRxrySPmLauBopkD8I=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.1/android-studio-stingray1-canary1-mac_arm.dmg";
+        sha256Hash = "sha256-W8AtVLsdTDPswgn+G4r0McHhos2QD8OnMqdqPqov4Y4=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.4/android-studio-stingray1-canary4-mac_arm.dmg";
       };
     };
   };
