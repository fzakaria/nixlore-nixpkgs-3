From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetds: 1.5.18 -> 1.6.6
Date: Mon, 17 Aug 2026 00:39:46 +0000
Message-ID: <553483.patch.c04f1cee8420@nixpkgs.nixlore.dev>
In-Reply-To: <553483@nixpkgs.nixlore.dev>
References: <553483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553483/commits/c04f1cee8420eee30057cbc32bf3babbd535151d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freetds/package.nix b/pkgs/by-name/fr/freetds/package.nix
index c78b27362194..2329779ef896 100644
--- a/pkgs/by-name/fr/freetds/package.nix
+++ b/pkgs/by-name/fr/freetds/package.nix
@@ -16,11 +16,11 @@ assert odbcSupport -> unixodbc != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freetds";
-  version = "1.5.18";
+  version = "1.6.6";
 
   src = fetchurl {
     url = "https://www.freetds.org/files/stable/freetds-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ayyLk7nufIOFXa90XeWHh5ADLxTbruVT2DqdIRuE3Us=";
+    hash = "sha256-FApcSR/vj0aC9gRUoW6PMW9zsGSif2BR9TIeS2p/BAY=";
   };
 
   patches = [
