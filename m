From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] phoenixd: 0.9.3 -> 0.9.5
Date: Sat, 21 Nov 2026 12:31:59 +0000
Message-ID: <591265.patch.bc61cdf5b081@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bc61cdf5b081282c0c0ea39d9b6ce44ec5858810
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phoenixd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ph/phoenixd/package.nix b/pkgs/by-name/ph/phoenixd/package.nix
index bd04854b1645..9d00b01377ce 100644
--- a/pkgs/by-name/ph/phoenixd/package.nix
+++ b/pkgs/by-name/ph/phoenixd/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phoenixd";
-  version = "0.9.3";
+  version = "0.9.5";
 
   src =
     let
@@ -27,9 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/ACINQ/phoenixd/releases/download/v${finalAttrs.version}/phoenixd-${finalAttrs.version}-${suffix}.zip";
       hash = selectSystem {
-        aarch64-darwin = "sha256-wtlRNxeQMc67RYRUOpDaHi+qBVC9mXOAoYKSqfvF2gU=";
-        x86_64-linux = "sha256-Tu+I8QZ/jT04yeiHemkOBMrvGPagBxVpU+e3TMJQgbI=";
-        aarch64-linux = "sha256-RUAMCYHsjR4+8ziJGVzlYEz52e1oKlwhDh5wLNa9588=";
+        aarch64-darwin = "sha256-Vlpw6WoepYJDfrkURFJmYTuZpM8kPiCBhmPR4MPn3kQ=";
+        x86_64-linux = "sha256-80+qeNSv0eaC+uW5CJPMFRyxCI9NruKzi5WpE1i/fIM=";
+        aarch64-linux = "sha256-NZ8r9mjOivZQw+OmNKqyd/PdS3gEcjkbpCFiFvQaw1w=";
       };
     };
 
