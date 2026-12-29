From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dask-awkward: 2026.2.1 -> 2026.12.0
Date: Tue, 29 Dec 2026 14:39:18 +0000
Message-ID: <608952.patch.bbda9dfae1c5@nixpkgs.nixlore.dev>
In-Reply-To: <608952@nixpkgs.nixlore.dev>
References: <608952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608952/commits/bbda9dfae1c513dc5fe737c81d224316ea0d354a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask-contrib/dask-awkward/compare/2026.2.1...2026.12.0

Changelog: https://github.com/dask-contrib/dask-awkward/releases/tag/2026.12.0
---
 pkgs/development/python-modules/dask-awkward/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index 679532444b78..ddfdb0ae516c 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dask-awkward";
-  version = "2026.2.1";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask-contrib";
     repo = "dask-awkward";
     tag = finalAttrs.version;
-    hash = "sha256-ICgJTV7DdESWD3QjxYw8pE20SeOmG5fU5b37Yojyylk=";
+    hash = "sha256-QaxHM7VmSN3xPzraAmnj0HvHL5oXVOdDbzceax13cU0=";
   };
 
   build-system = [
