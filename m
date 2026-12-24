From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lintspec: 0.20.0 -> 0.21.0
Date: Thu, 24 Dec 2026 21:46:48 +0000
Message-ID: <607054.patch.055d5bec9b73@nixpkgs.nixlore.dev>
In-Reply-To: <607054@nixpkgs.nixlore.dev>
References: <607054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607054/commits/055d5bec9b7377367fd73703281a453ed3fb31a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224214648.9mPtfmKbl6MCN_GY9HJeXjBCR6HfuH-Uw9A_SMIbG3U@z>

---
 pkgs/by-name/li/lintspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lintspec/package.nix b/pkgs/by-name/li/lintspec/package.nix
index 12e3e9c6ce17..4f2ba0627299 100644
--- a/pkgs/by-name/li/lintspec/package.nix
+++ b/pkgs/by-name/li/lintspec/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lintspec";
-  version = "0.20.0";
+  version = "0.21.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "lintspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sW18AZ7Bpjkp/pruJSD1Ap4xHGWNiCaMwn1mocPg1LU=";
+    hash = "sha256-RV8V49gxpIwwOWdhaxSv9GWPkoKiKUlz0LBrlItvzCs=";
   };
 
-  cargoHash = "sha256-Ndev37CKToKyHXexg2SkZIYqmkgoQMQq232r8ZrdaL8=";
+  cargoHash = "sha256-rJEp41TXJ6PeRu8Opf74WWdtzAZQ4uP820jZfczWlNk=";
   cargoBuildFlags = [
     "--package"
     "lintspec"
