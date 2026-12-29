From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmd: 7.30.0 -> 7.31.0
Date: Tue, 29 Dec 2026 01:57:18 +0000
Message-ID: <608774.patch.86cad0324bb0@nixpkgs.nixlore.dev>
In-Reply-To: <608774@nixpkgs.nixlore.dev>
References: <608774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608774/commits/86cad0324bb067ecef77d78361d7cc4ba78122eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmd/package.nix b/pkgs/by-name/pm/pmd/package.nix
index 1af7332386ee..22376c3eadc5 100644
--- a/pkgs/by-name/pm/pmd/package.nix
+++ b/pkgs/by-name/pm/pmd/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmd";
-  version = "7.30.0";
+  version = "7.31.0";
 
   src = fetchurl {
     url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${finalAttrs.version}/pmd-dist-${finalAttrs.version}-bin.zip";
-    hash = "sha256-FPvzTby1HoleJ8M4mM1tfp0CixzCKuI6XosQD3U4RG4=";
+    hash = "sha256-u/+j1552r4B5ssh570fR3/CD9CsVOE0ItUsVJjwHeSU=";
   };
 
   nativeBuildInputs = [
