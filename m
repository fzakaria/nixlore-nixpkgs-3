From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-protos: 1.0.455 -> 1.0.660
Date: Sun, 12 Apr 2026 23:46:46 +0000
Message-ID: <509417.patch.1d6fb9433e2b@nixpkgs.nixlore.dev>
In-Reply-To: <509417@nixpkgs.nixlore.dev>
References: <509417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509417/commits/1d6fb9433e2b5c6b405e351cb3ffaa2115844b12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-protos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-protos/default.nix b/pkgs/development/python-modules/dbt-protos/default.nix
index b9b37721e264..eed941226750 100644
--- a/pkgs/development/python-modules/dbt-protos/default.nix
+++ b/pkgs/development/python-modules/dbt-protos/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-protos";
-  version = "1.0.455";
+  version = "1.0.660";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "proto-python-public";
     tag = "v${version}";
-    hash = "sha256-o0H5sGXVxiZgc9Vdwgd5IUlzqHRqSuYbkwI/R9M8uY8=";
+    hash = "sha256-JQCk5/qt2v9474jsOfVCz61ScyKBYPM7vwE4T6PtSe8=";
   };
 
   build-system = [
