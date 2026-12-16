From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2026.2.2.11 -> 2026.2.3.6
Date: Wed, 16 Dec 2026 20:08:53 +0000
Message-ID: <603389.patch.0efdb882411c@nixpkgs.nixlore.dev>
In-Reply-To: <603389@nixpkgs.nixlore.dev>
References: <603389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603389/commits/0efdb882411cb13af7a7ee87a69f55dc4b51c146
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 03632be96d8a..159be20d0cd7 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -75,15 +75,15 @@ let
         }
     );
   stableVersion = {
-    version = "2026.2.2.11"; # "Android Studio Rabbit 2 | 2026.2.2 Patch 3"
+    version = "2026.2.3.6"; # "Android Studio Rabbit 3 | 2026.2.3"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-HHzPbbsKxjduOxXlNglvGHhiG0tVhtgeIlEM2DXxQ40=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.2.11/android-studio-rabbit2-patch3-linux.tar.gz";
+        sha256Hash = "sha256-v4Nc7863yqo4Zm2JtntrJQLNdeM/DX4cOaM7XzSfCIk=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.2.3.6/android-studio-rabbit3-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-bsvKM6VsWvCRbdry6M/Jqsn9KP2uMOx8X1rQGUS3OVY=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.2.11/android-studio-rabbit2-patch3-mac_arm.dmg";
+        sha256Hash = "sha256-dRbpbihqK4kh87hib9JzfNrnS7BG+RGFFZiLPQcdXRQ=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.2.3.6/android-studio-rabbit3-mac_arm.dmg";
       };
     };
   };
