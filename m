From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glean-parser: 20.2.0 -> 23.0.2
Date: Sun, 01 Nov 2026 18:29:19 +0000
Message-ID: <581872.patch.b93140da88b0@nixpkgs.nixlore.dev>
In-Reply-To: <581872@nixpkgs.nixlore.dev>
References: <581872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581872/commits/b93140da88b09ec1da0e408bf9a908947a97fa73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glean-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
index 7322ef8bb777..27e5288cff3b 100644
--- a/pkgs/development/python-modules/glean-parser/default.nix
+++ b/pkgs/development/python-modules/glean-parser/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "glean-parser";
-  version = "20.2.0";
+  version = "23.0.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "glean_parser";
     inherit version;
-    hash = "sha256-CP7Dh8XSpoOkMVLWmUIAlG5vBpc8yQW3yHYX+y1XsMU=";
+    hash = "sha256-AeTT4oU9thsSYf9b+Q0KNMH0Ale9DtoM9siesfhBc4s=";
   };
 
   build-system = [
