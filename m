From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frescobaldi: 4.0.7 -> 4.0.8
Date: Mon, 14 Dec 2026 08:43:32 +0000
Message-ID: <602239.patch.adde052ef04c@nixpkgs.nixlore.dev>
In-Reply-To: <602239@nixpkgs.nixlore.dev>
References: <602239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602239/commits/adde052ef04c28112145b09c3a4ac912543514f1
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frescobaldi/frescobaldi/compare/v4.0.7...v4.0.8
---
 pkgs/by-name/fr/frescobaldi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
index abc971e3d660..dcf1935fda22 100644
--- a/pkgs/by-name/fr/frescobaldi/package.nix
+++ b/pkgs/by-name/fr/frescobaldi/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "frescobaldi";
-  version = "4.0.7";
+  version = "4.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frescobaldi";
     repo = "frescobaldi";
     tag = "v${version}";
-    hash = "sha256-tCFK6UHLxDwouqyMbGPLXMtHsMdZ9SURGHV5GJm7z/4=";
+    hash = "sha256-8HThmv0zuhaBDTp6PhfOoDlGN8tXefPBvowP2naY1Ig=";
   };
 
   dependencies = with python3Packages; [
