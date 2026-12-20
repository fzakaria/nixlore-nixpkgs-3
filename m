From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2026.3.1.5 -> 2026.3.2.1
Date: Sun, 20 Dec 2026 16:47:12 +0000
Message-ID: <605119.patch.35af15f06685@nixpkgs.nixlore.dev>
In-Reply-To: <605119@nixpkgs.nixlore.dev>
References: <605119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605119/commits/35af15f0668520daba6b2b08e11bd0a9e124e72e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 159be20d0cd7..67db0f748b43 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -101,15 +101,15 @@ let
     };
   };
   latestVersion = {
-    version = "2026.3.1.5"; # "Android Studio Stingray 1 | 2026.3.1 Canary 5"
+    version = "2026.3.2.1"; # "Android Studio Stingray 2 | 2026.3.2 Canary 1"
     sources = {
       x86_64-linux = {
-        sha256Hash = "sha256-3cvTbU4yWIwLIENnKMvcquxtaZGZ3QfqUzWKzhW62hs=";
-        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.1.5/android-studio-stingray1-canary5-linux.tar.gz";
+        sha256Hash = "sha256-iRaJsWKr0+IAEs64SP5EcRxJZNr88/zygsJDiJtkXgs=";
+        url = "https://edgedl.me.gvt1.com/android/studio/ide-zips/2026.3.2.1/android-studio-stingray2-canary1-linux.tar.gz";
       };
       aarch64-darwin = {
-        sha256Hash = "sha256-Pvwaa96lQAoUSDZu9fbQVuuIxn4wmWHrWuvWo8jOZbM=";
-        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.1.5/android-studio-stingray1-canary5-mac_arm.dmg";
+        sha256Hash = "sha256-nGnkmY6Mb5gJWamOheDSmuM0FdPLO2HOaVBhhsIc+U4=";
+        url = "https://edgedl.me.gvt1.com/android/studio/install/2026.3.2.1/android-studio-stingray2-canary1-mac_arm.dmg";
       };
     };
   };
