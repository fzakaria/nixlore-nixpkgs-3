From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sqlite3-to-mysql: 2.5.6 -> 2.6.0
Date: Fri, 22 May 2026 08:43:09 +0000
Message-ID: <522957.patch.11f6cbffbe6b@nixpkgs.nixlore.dev>
In-Reply-To: <522957@nixpkgs.nixlore.dev>
References: <522957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522957/commits/11f6cbffbe6b171933baa48d5673e4038c361bdd
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260522084309.Nns2EaCmimeVQjCYaio_deHx57IN3Ic5i7EYKoJZdtg@z>

Changelog: https://github.com/techouse/sqlite3-to-mysql/releases/tag/v2.6.1
Diff: https://github.com/techouse/sqlite3-to-mysql/compare/v2.5.6...v2.6.1

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index 7506be3517c5..c52445c45076 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlite3-to-mysql";
-  version = "2.5.6";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "techouse";
     repo = "sqlite3-to-mysql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6WIGQVZZBWVGP8nr7Gxvd3j9wrt08EcCmb9ljRMkUgc=";
+    hash = "sha256-pztm/B9bogIMNSN6P08T6BKAKda+S79k/T3hCubPPBQ=";
   };
 
   build-system = with python3Packages; [
