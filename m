From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.tideways: 5.49.0 -> 5.49.2
Date: Tue, 22 Dec 2026 04:22:31 +0000
Message-ID: <605847.patch.e05aa09b4d33@nixpkgs.nixlore.dev>
In-Reply-To: <605847@nixpkgs.nixlore.dev>
References: <605847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605847/commits/e05aa09b4d3365194375eb115a3268407db6ac51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/tideways/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/tideways/default.nix b/pkgs/development/php-packages/tideways/default.nix
index b22852c62e80..1127d0923803 100644
--- a/pkgs/development/php-packages/tideways/default.nix
+++ b/pkgs/development/php-packages/tideways/default.nix
@@ -26,7 +26,7 @@ in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tideways-php";
   extensionName = "tideways";
-  version = "5.49.0";
+  version = "5.49.2";
 
   src =
     finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
@@ -46,15 +46,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-MdMyEjiGDHwwVWf+53AB6BYmu3BC176l1sDPoQMAT3Y=";
+        hash = "sha256-5NhOta7mqO77llbILdE9DIybefAGsq5h9S4gLTl9Euw=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-arm64.tar.gz";
-        hash = "sha256-h+2quRMNTHndnU1kFaahcygl8dRDsOv3ms+1akE1df8=";
+        hash = "sha256-PFDMYap06IwrQqqkY0BNg+pZKUg2nljcQcGeHHEaETY=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-macos-arm.tar.gz";
-        hash = "sha256-MRhXCr/J0CR1KSVRlQWUh/WG44JBgxr0YbDZPGNbpFo=";
+        hash = "sha256-rDk7uheZAibDvNQSwCZAUf4yGXf0vmSq2rlfYL400ww=";
       };
     };
 
