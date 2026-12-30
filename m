From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivpn-ui: 3.16.1 -> 3.17.1
Date: Wed, 30 Dec 2026 13:40:49 +0000
Message-ID: <609433.patch.1457a34ebe23@nixpkgs.nixlore.dev>
In-Reply-To: <609433@nixpkgs.nixlore.dev>
References: <609433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609433/commits/1457a34ebe2385c4c373c7227e76cec5b76431b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
index ae9b2213245b..f48175e61cfb 100644
--- a/pkgs/by-name/iv/ivpn-ui/package.nix
+++ b/pkgs/by-name/iv/ivpn-ui/package.nix
@@ -14,18 +14,18 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "ivpn-ui";
-  version = "3.16.1";
+  version = "3.17.1";
 
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sbi4B9gNzgipsqgTxbPrZRNjB5ulwp0gmCwjYyyYj6o=";
+    hash = "sha256-XwSwh2sKs23PKP4FNkakS4DU5Ik3gp2rBXGgHJhqaRo=";
   };
 
   sourceRoot = "source/ui";
 
-  npmDepsHash = "sha256-fQQEhTa9m0ixcv1DlIQaldFFLkvhbWCXoDge/U5xtDU=";
+  npmDepsHash = "sha256-ZbbmBxVEbHXLnR9rWkEhVP73RCm1bkPNFifFSlbVGbk=";
 
   nativeBuildInputs = [
     copyDesktopItems
