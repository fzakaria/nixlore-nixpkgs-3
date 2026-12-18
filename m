From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.20.2 -> 1.21.0
Date: Fri, 18 Dec 2026 16:31:12 +0000
Message-ID: <604287.patch.039000987268@nixpkgs.nixlore.dev>
In-Reply-To: <604287@nixpkgs.nixlore.dev>
References: <604287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604287/commits/0390009872687bf7d7788865e13faf08ca5d637e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.20.2...v1.21.0

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.21.0
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 8b8b4350ae07..3d4ff75bd04e 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.20.2";
+  version = "1.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T1YCbplO9LlU9HjYVyvGYSrWdEoSOOdz/nx7Go6KhRg=";
+    hash = "sha256-1sdVGIVj/ZVojsTpA1FiE4ZD5yI1NlprHIs8b+Pznlk=";
   };
 
   build-system = [ hatchling ];
