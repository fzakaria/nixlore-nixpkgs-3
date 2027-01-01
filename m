From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.ghapi: 2.1.7 -> 2.1.18
Date: Fri, 01 Jan 2027 23:22:58 +0000
Message-ID: <610352.patch.8e29efb88db1@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/8e29efb88db1b8dba6fa7285bf7e81e5ee4022cf
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AnswerDotAI/ghapi/releases/tag/2.1.18
---
 pkgs/development/python-modules/ghapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index cc677e9efc10..9b56398a10ea 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ghapi";
-  version = "2.1.7";
+  version = "2.1.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "ghapi";
     tag = finalAttrs.version;
-    hash = "sha256-MIxogtl8NxV0ix3esWUn4LMExsRZACZBio6iwrNsL9M=";
+    hash = "sha256-4JOwuEm8mEM9Yz7L9G2daHf1PQstmCaZFJovaHGufYY=";
   };
 
   build-system = [ setuptools ];
