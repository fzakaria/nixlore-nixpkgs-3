From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numr: 0.9.3 -> 0.11.2
Date: Fri, 25 Dec 2026 06:59:31 +0000
Message-ID: <607135.patch.0e00dcb5b519@nixpkgs.nixlore.dev>
In-Reply-To: <607135@nixpkgs.nixlore.dev>
References: <607135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607135/commits/0e00dcb5b5197e48a6fa7d031ec07fbda334309b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index 86f13e659a3d..962db976fae0 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "numr";
-  version = "0.9.3";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "nasedkinpv";
     repo = "numr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jpHkKqALN85rbSswU1/nRUi064VKkbbDoNoeyXOhTWU=";
+    hash = "sha256-ZLlXWSdhtVvOzBLMG0lI+miMGMfin4BQIlo0ngwe2x4=";
   };
 
-  cargoHash = "sha256-x0frzDiD2kr0geNOZagc1n7bs0UH6StG1Va0Q5EQFl4=";
+  cargoHash = "sha256-jRrGJSpSV87eXrAGXDmeA2+PCbUOCWWMeZ7NvV2IAc0=";
 
   checkFlags = [
     # Skip tests that require network access
