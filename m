From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2026.3.2.1 -> 2026.3.2.3
Date: Sat, 02 Jan 2027 05:18:47 +0000
Message-ID: <610440.patch.5b72bedfbadb@nixpkgs.nixlore.dev>
In-Reply-To: <610440@nixpkgs.nixlore.dev>
References: <610440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610440/commits/5b72bedfbadbb7cc35b6760960f9982859a45132
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 755b11802139..8357556a661e 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -101,15 +101,15 @@ let
     };
   };
   latestVersion = {
-    version = "2026.3.2.1"; # "Android Studio Stingray 2 | 2026.3.2 Canary 1"
+    version = "2026.3.2.3"; # "Android Studio Stingray 2 | 2026.3.2 Canary 3"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-iRaJsWKr0+IAEs64SP5EcRxJZNr88/zygsJDiJtkXgs=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.2.1/android-studio-stingray2-canary1-linux.tar.gz";
+        sha256Hash = "sha256-VvBY3D+oFkNAA1HHAaRnCZmByJ4mQYz6mA1zrpcQwDM=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.2.3/android-studio-stingray2-canary3-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-nGnkmY6Mb5gJWamOheDSmuM0FdPLO2HOaVBhhsIc+U4=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.2.1/android-studio-stingray2-canary1-mac_arm.dmg";
+        sha256Hash = "sha256-/Cq36rXmPAsR2mOkPLI4WTrkvAyA/gvNOpezPYfgJEs=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.2.3/android-studio-stingray2-canary3-mac_arm.dmg";
       };
     };
   };
