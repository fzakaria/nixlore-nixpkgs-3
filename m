From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: 2.9.1 -> 2.10.0
Date: Mon, 14 Dec 2026 10:27:51 +0000
Message-ID: <602267.patch.d3d60fa267b5@nixpkgs.nixlore.dev>
In-Reply-To: <602267@nixpkgs.nixlore.dev>
References: <602267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602267/commits/d3d60fa267b531f63d2b666eed4a13109ab886ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index b743f79b7e8d..a5b1907dc7af 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "2.9.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X2paP7G3QWNjm7Sml1k1LAmgPUkt+D5X9vx8Mg5Krt0=";
+    hash = "sha256-pezu9krkiHiOqU0eXft4y0eJAFoR1jYWOeZ6FbkNEHI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-IyfEPq5fDFTu8Fmg1nL6+Ap1I/ugiyxNGYNxgVdu9DQ=";
+    hash = "sha256-HxBqjzHqBPO7ERr5F5s2iyPZkan0yHivERQd9KqYo1k=";
   };
 
   nativeBuildInputs = [
