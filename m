From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Sat, 19 Dec 2026 23:27:33 +0000
Message-ID: <604849.patch.c204a32cfd92@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849/commits/c204a32cfd92fedd2d69cb533b2ed99cf93052b2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219232733.4r-9WWe3elJ3Bh164Rsv1sa1ALUJxdJaOo8kmJgVNio@z>

Diff: https://github.com/posit-dev/py-shiny/compare/v1.9.0...v1.11.0

Changelog: https://github.com/posit-dev/py-shiny/blob/v1.11.0/CHANGELOG.md
---
 pkgs/development/python-modules/shiny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 19d345ac8e31..e5e8de89f7f3 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -49,14 +49,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "shiny";
-  version = "1.9.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "py-shiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KhjMAfpvkEmgOEiW8fL+zPLKC5LXYtZ0bA7eK89dFlc=";
+    hash = "sha256-qcjCIxyjPSyhNGhGjFZtOyJxqkbDl9jyYxPzwjlAUT8=";
   };
 
   build-system = [
