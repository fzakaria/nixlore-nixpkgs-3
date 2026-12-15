From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: 3.8.20 -> 3.8.21
Date: Tue, 15 Dec 2026 03:13:34 +0000
Message-ID: <602618.patch.1feecaee0949@nixpkgs.nixlore.dev>
In-Reply-To: <602618@nixpkgs.nixlore.dev>
References: <602618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602618/commits/1feecaee0949a5e1b3fa82cf0efd5d7bfcc2fb4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 339066bcf76b..940981fe01f3 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -49,14 +49,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spacy";
-  version = "3.8.20";
+  version = "3.8.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "spaCy";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-Yrtu0pA/SuWcZ4t95InnzlRWRZpQ6pP2f/hpfd0c+QI=";
+    hash = "sha256-Ce9OMqUTzH52dUl7N8agmcEIkYQqzZzt5/hgesyOr4A=";
   };
 
   build-system = [
