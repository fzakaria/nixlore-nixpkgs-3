From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.beta: 2026.2.3.5 -> 2026.3.1.7
Date: Mon, 21 Dec 2026 23:03:18 +0000
Message-ID: <605752.patch.d845b8825d60@nixpkgs.nixlore.dev>
In-Reply-To: <605752@nixpkgs.nixlore.dev>
References: <605752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605752/commits/d845b8825d60260143ff955b6551fe24d3acb917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 67db0f748b43..b7e04e9a7df7 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -88,15 +88,15 @@ let
     };
   };
   betaVersion = {
-    version = "2026.2.3.5"; # "Android Studio Rabbit 3 | 2026.2.3 RC 2"
+    version = "2026.3.1.7"; # "Android Studio Stingray 1 | 2026.3.1 RC 1"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-dT2pCxfDny6QYmBbbdnPyM6XFy2yk9KLjEtxFEt2PwE=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.5/android-studio-rabbit3-rc2-linux.tar.gz";
+        sha256Hash = "sha256-VkaSKCmRbTlzQK/Om77FsqgpSC7x6aoFcHjRjQe4+zw=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.7/android-studio-stingray1-rc1-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-mMlbvKvTPRYBdHdTFL7My3u+YMlk54u78WRQvWEmWSQ=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.5/android-studio-rabbit3-rc2-mac_arm.dmg";
+        sha256Hash = "sha256-Czwd/fKPd8mny2RUri5b81XwYZLf3Afda6y+bSCYgi4=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.7/android-studio-stingray1-rc1-mac_arm.dmg";
       };
     };
   };
