From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio-server: 3.13.1 -> 3.14.0
Date: Tue, 22 Dec 2026 20:06:44 +0000
Message-ID: <606101.patch.ebbc4678edac@nixpkgs.nixlore.dev>
In-Reply-To: <606101@nixpkgs.nixlore.dev>
References: <606101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606101/commits/ebbc4678edac228c2a473739d86428be1a0300fd
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index 4a5945ddce9b..750f223965a5 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (
 
         pnpm = pnpm_10;
         fetcherVersion = 3;
-        hash = "sha256-KDddB7WojUt9ECAqYoOjYBiPItRQZZ4u7utLD729AXk=";
+        hash = "sha256-4A/g8k/rSw1luT1Itz0GQCJOZzFZsX7wp38cfOSZ3hg=";
       };
 
       nativeBuildInputs = [
@@ -60,18 +60,18 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;
 
     pname = "wealthfolio-server";
-    version = "3.13.1";
+    version = "3.14.0";
 
     src = fetchFromGitHub {
       owner = "wealthfolio";
       repo = "wealthfolio";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-GqtobbhoBJjvD4UNiY75QlkaLf3HNZzGQqtqsbacOuo=";
+      hash = "sha256-NGOKpw11Ftf3l2otSn4by36ReNO/ljcWh6OzbllvfLU=";
     };
 
     cargoRoot = ".";
     buildAndTestSubdir = "apps/server";
-    cargoHash = "sha256-7dX4ObWiFACy22+4N8kz6vgo/XyM3fyiV3trYLThv9E=";
+    cargoHash = "sha256-/WweNaFsALfd48qi4lHPAjjN1VN5pMgp8UYEjZKSXsA=";
 
     env = {
       OPENSSL_NO_VENDOR = 1;
