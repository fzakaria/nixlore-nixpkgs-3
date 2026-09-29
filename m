From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micronaut: 5.1.5 -> 5.2.9
Date: Tue, 29 Sep 2026 15:28:24 +0000
Message-ID: <568298.patch.375e2cbc1277@nixpkgs.nixlore.dev>
In-Reply-To: <568298@nixpkgs.nixlore.dev>
References: <568298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568298/commits/375e2cbc127765b1cdcfd39d6f58c9844c0b0218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micronaut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/micronaut/package.nix b/pkgs/by-name/mi/micronaut/package.nix
index 9c7f1a068ad5..7ce18e7a9b36 100644
--- a/pkgs/by-name/mi/micronaut/package.nix
+++ b/pkgs/by-name/mi/micronaut/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "micronaut";
-  version = "5.1.5";
+  version = "5.2.9";
 
   src = fetchzip {
     url = "https://github.com/micronaut-projects/micronaut-starter/releases/download/v${finalAttrs.version}/micronaut-cli-${finalAttrs.version}.zip";
-    hash = "sha256-Dkaevauxol3Xi6gPXQrGzzD5I8N5wJwhlxeMPGpr7TQ=";
+    hash = "sha256-wmXriL9AS0ijfDHn/0GmDfK2ObzWyV0YdPYc9z2w1ew=";
   };
 
   nativeBuildInputs = [
