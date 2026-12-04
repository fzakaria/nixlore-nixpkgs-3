From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.21.0 -> 1.21.2
Date: Fri, 04 Dec 2026 10:57:44 +0000
Message-ID: <597458.patch.6304e7a60fc7@nixpkgs.nixlore.dev>
In-Reply-To: <597458@nixpkgs.nixlore.dev>
References: <597458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597458/commits/6304e7a60fc7a2b4caa0e41209e58e184740fb39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 3d4ff75bd04e..11c440fefb09 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.21.0";
+  version = "1.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1sdVGIVj/ZVojsTpA1FiE4ZD5yI1NlprHIs8b+Pznlk=";
+    hash = "sha256-Vb1pHCPhaOsaF6o9LDO5Ng+11XqEFaFVLa9LsbrOacI=";
   };
 
   build-system = [ hatchling ];
