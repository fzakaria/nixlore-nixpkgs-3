From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-common: 1.39.0-unstable-2026-08-11 -> 1.39.0-unstable-2026-12-18
Date: Sat, 26 Dec 2026 04:35:32 +0000
Message-ID: <607512.patch.cd69935e7b90@nixpkgs.nixlore.dev>
In-Reply-To: <607512@nixpkgs.nixlore.dev>
References: <607512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607512/commits/cd69935e7b909e0736b3bd51a14bc3f9efab269a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 67504ddd7144..58942491265e 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dbt-common";
-  version = "1.39.0-unstable-2026-08-11";
+  version = "1.39.0-unstable-2026-12-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-common";
-    rev = "8d30480347d1539d207c54cfe2413e8ef8884d9c"; # They don't tag releases
-    hash = "sha256-avlng40osJQM5CH5Wp2x8gw0nj2Oab1VucD8ve7Mx+U=";
+    rev = "b0c9812f55dedab47a566745978268afd7ee92f4"; # They don't tag releases
+    hash = "sha256-0hbIulrDI0AoHxxz8t7bDrnGvgml1Yes6VUbqlIe4fc=";
   };
 
   build-system = [ hatchling ];
