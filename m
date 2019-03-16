From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed licenses
Date: Sat, 16 Mar 2019 19:27:23 +0000
Message-ID: <57766.patch.554d745d67c1@nixpkgs.nixlore.dev>
In-Reply-To: <57766@nixpkgs.nixlore.dev>
References: <57766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57766/commits/554d745d67c1558d9fb4acf0c36050ff65d7cd60
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Markups/default.nix             | 2 +-
 .../development/python-modules/python-markdown-math/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/Markups/default.nix b/pkgs/development/python-modules/Markups/default.nix
index bf112649bd7f..6fe41e404192 100644
--- a/pkgs/development/python-modules/Markups/default.nix
+++ b/pkgs/development/python-modules/Markups/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   meta = {
     description = "A wrapper around various text markup languages.";
     homepage = https://github.com/retext-project/pymarkups;
-    license = lib.licenses.bsd;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ klntsky ];
   };
 }
diff --git a/pkgs/development/python-modules/python-markdown-math/default.nix b/pkgs/development/python-modules/python-markdown-math/default.nix
index 3347e5b76cca..053b4897e833 100644
--- a/pkgs/development/python-modules/python-markdown-math/default.nix
+++ b/pkgs/development/python-modules/python-markdown-math/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   meta = {
     description = "Math extension for Python-Markdown";
     homepage = https://github.com/mitya57/python-markdown-math;
-    license = lib.licenses.bsd;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ klntsky ];
   };
 }
