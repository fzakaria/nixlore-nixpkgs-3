From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioamazondevices: 18.3.1 -> 18.6.0
Date: Wed, 30 Dec 2026 18:36:09 +0000
Message-ID: <609527.patch.138650b466b0@nixpkgs.nixlore.dev>
In-Reply-To: <609527@nixpkgs.nixlore.dev>
References: <609527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609527/commits/138650b466b0a43c8281fcbc2ce9dcd6b8ae9d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index 4520402dcf31..c4a6c5387f2e 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioamazondevices";
-  version = "18.3.1";
+  version = "18.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U/OGo9j8Y6G6RxaUlyzQ/nJviPydGzblhg7siOumfUY=";
+    hash = "sha256-WRKTb+xuPKNdjjxgCLxBX5l8BfKxWhPN0eNWUWLtTao=";
   };
 
   postPatch = ''
