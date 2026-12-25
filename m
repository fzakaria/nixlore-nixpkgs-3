From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ytmusicapi: 1.12.4 -> 1.12.5
Date: Fri, 25 Dec 2026 21:22:44 +0000
Message-ID: <607402.patch.07e08fb42d1f@nixpkgs.nixlore.dev>
In-Reply-To: <607402@nixpkgs.nixlore.dev>
References: <607402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607402/commits/07e08fb42d1f857699cb2cfd6328417b10c03334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigma67/ytmusicapi/compare/1.12.4...1.12.5

Changelog: https://github.com/sigma67/ytmusicapi/releases/tag/1.12.5
---
 pkgs/development/python-modules/ytmusicapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ytmusicapi/default.nix b/pkgs/development/python-modules/ytmusicapi/default.nix
index eed067ce47d3..56cd68b20e17 100644
--- a/pkgs/development/python-modules/ytmusicapi/default.nix
+++ b/pkgs/development/python-modules/ytmusicapi/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ytmusicapi";
-  version = "1.12.4";
+  version = "1.12.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sigma67";
     repo = "ytmusicapi";
     tag = version;
-    hash = "sha256-JdAiacbuyUwtEFu8FtBnNeueJlI89wo+k41gNC8g+oA=";
+    hash = "sha256-pygSoSJ5rN/P+qzF5CA0d6oDhZO1vScSfNd7OqfsB6k=";
   };
 
   build-system = [ setuptools-scm ];
