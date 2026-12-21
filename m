From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speakeasy-cli: 1.814.2 -> 1.814.7
Date: Mon, 21 Dec 2026 16:44:54 +0000
Message-ID: <605612.patch.9f8537b9d052@nixpkgs.nixlore.dev>
In-Reply-To: <605612@nixpkgs.nixlore.dev>
References: <605612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605612/commits/9f8537b9d052c81ab2e08f5246ae27b52eea1cf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakeasy-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
index d84e87c74f1a..94e2f434f55f 100644
--- a/pkgs/by-name/sp/speakeasy-cli/package.nix
+++ b/pkgs/by-name/sp/speakeasy-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "speakeasy-cli";
-  version = "1.814.2";
+  version = "1.814.7";
 
   sourceRoot = ".";
   src =
@@ -33,15 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_amd64.zip";
-        hash = "sha256-tgkt/mD8GfpJE1A+VNkOkGq63CYDKNI+R+Xy5nO92XY=";
+        hash = "sha256-etcOHWnGft4MMdJI/8/hTu2+kmF+z8inNEhM0Y93asw=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_darwin_arm64.zip";
-        hash = "sha256-zcwpvVWF/NhBTEMMX+R+x3aXCNPR/dXQZyRph1r/Eto=";
+        hash = "sha256-ecLoZgfemc1YzFpTqGGTh+PPzxOzsFnEbmt/YlyN4Co=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_arm64.zip";
-        hash = "sha256-Ms3HTK4ALiBKEBbMs33XLiDVGJZb9uV8QrFKLY1d9f4=";
+        hash = "sha256-h2/f8DKMBjjZxKlo2iMvLjpAwebO7wQOC0amPLbhoUY=";
       };
     };
     updateScript = writeShellScript "update-speakeasy" ''
