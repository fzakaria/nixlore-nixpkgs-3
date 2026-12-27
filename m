From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homer: 26.12.1 -> 26.12.3
Date: Sun, 27 Dec 2026 13:46:14 +0000
Message-ID: <608056.patch.8be4bc5b9dc6@nixpkgs.nixlore.dev>
In-Reply-To: <608056@nixpkgs.nixlore.dev>
References: <608056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608056/commits/8be4bc5b9dc6faa124205f7d10d6243646cc0606
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
index b6b8d97042c8..329c779be13a 100644
--- a/pkgs/by-name/ho/homer/package.nix
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "homer";
-  version = "26.12.1";
+  version = "26.12.3";
 
   src = fetchFromGitHub {
     owner = "bastienwirtz";
     repo = "homer";
     rev = "v${version}";
-    hash = "sha256-lbiZEpodsRvTVK+vlg9QGx1w+gxIRZZe4/3MZEm8MLI=";
+    hash = "sha256-quGuUS/a0dOJ7shCvECm1KKZQkRJ9QK3HUfti4GXhWI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-rojjg4UeZoncEsIQ14pndZBk9nYki8LPkhLyhiGRUD0=";
+    hash = "sha256-PiyaGHKuxWMmEmqN0kadsi4BE8E1kI/2HrnuNRPw1tM=";
   };
 
   nativeBuildInputs = [
