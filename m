From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homer: 26.11.4 -> 26.12.1
Date: Tue, 15 Dec 2026 13:20:55 +0000
Message-ID: <602770.patch.7cc01da9da61@nixpkgs.nixlore.dev>
In-Reply-To: <602770@nixpkgs.nixlore.dev>
References: <602770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602770/commits/7cc01da9da61752d923d35e1b269e475ca2be6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index 9bb4b5fa4e95..b6b8d97042c8 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "26.11.4";
+  version = "26.12.1";
 
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-1Gxu+ZyLwS4dhoZ5AiBDP5HT0HOOp4ZjD+mjwwsz3XQ=";
+    hash = "sha256-lbiZEpodsRvTVK+vlg9QGx1w+gxIRZZe4/3MZEm8MLI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-bDGbKKqp6TGFwh2qbBYOnfI8+MwiRheipYBJyrupDKc=";
+    hash = "sha256-rojjg4UeZoncEsIQ14pndZBk9nYki8LPkhLyhiGRUD0=";
   };
 
   nativeBuildInputs = [
