From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar-app-font: 3.0.46 -> 3.0.54
Date: Tue, 22 Dec 2026 05:06:16 +0000
Message-ID: <605857.patch.8e2a6a41cc86@nixpkgs.nixlore.dev>
In-Reply-To: <605857@nixpkgs.nixlore.dev>
References: <605857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605857/commits/8e2a6a41cc86f0da9e0747422fb25fc95d7f3c97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar-app-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index 0a6afd48a644..2a77be9dcca5 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sketchybar-app-font";
-  version = "3.0.46";
+  version = "3.0.54";
 
   src = fetchFromGitHub {
     owner = "kvndrsslr";
     repo = "sketchybar-app-font";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2l+6WadBX1TqOpwLHxRbEGNTUftKMlSTOdLd1WV6NZg=";
+    hash = "sha256-Q1M1YfghIVWrpaedLxLgFpvQxjvzM+A2dkhy4YmkCeU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
