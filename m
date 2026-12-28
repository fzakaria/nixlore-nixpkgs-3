From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2026.2.3.6 -> 2026.2.3.7
Date: Mon, 28 Dec 2026 22:31:18 +0000
Message-ID: <608694.patch.564f3755b9a5@nixpkgs.nixlore.dev>
In-Reply-To: <608694@nixpkgs.nixlore.dev>
References: <608694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608694/commits/564f3755b9a55c7ee5c7841415fe167422ff13cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index b7e04e9a7df7..755b11802139 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -75,15 +75,15 @@ let
         }
     );
   stableVersion = {
-    version = "2026.2.3.6"; # "Android Studio Rabbit 3 | 2026.2.3"
+    version = "2026.2.3.7"; # "Android Studio Rabbit 3 | 2026.2.3 Patch 1"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-v4Nc7863yqo4Zm2JtntrJQLNdeM/DX4cOaM7XzSfCIk=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.6/android-studio-rabbit3-linux.tar.gz";
+        sha256Hash = "sha256-8vdmfmEibgVQ1B8zgs09pod0RkuZFG1dqi50S/2pytk=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.7/android-studio-rabbit3-patch1-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-dRbpbihqK4kh87hib9JzfNrnS7BG+RGFFZiLPQcdXRQ=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.6/android-studio-rabbit3-mac_arm.dmg";
+        sha256Hash = "sha256-XEaaZHweaGwkHiF/qnHOxowrhLJ1VpfMnSAWwvkQvEM=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.7/android-studio-rabbit3-patch1-mac_arm.dmg";
       };
     };
   };
