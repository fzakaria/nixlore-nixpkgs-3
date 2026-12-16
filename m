From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonrpc-base: 2.3.0 -> 2.4.0
Date: Wed, 16 Dec 2026 21:00:23 +0000
Message-ID: <603406.patch.8c1836360a88@nixpkgs.nixlore.dev>
In-Reply-To: <603406@nixpkgs.nixlore.dev>
References: <603406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603406/commits/8c1836360a8810d8d7001253e9c67d11cf1dfe02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpc-base/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpc-base/default.nix b/pkgs/development/python-modules/jsonrpc-base/default.nix
index 640b9e304da2..d6e1084a15f5 100644
--- a/pkgs/development/python-modules/jsonrpc-base/default.nix
+++ b/pkgs/development/python-modules/jsonrpc-base/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jsonrpc-base";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emlove";
     repo = "jsonrpc-base";
     tag = version;
-    hash = "sha256-6+j+k4Ka7dijtwzMhe6nneRaTgaE2iE6+GfHzooeQDM=";
+    hash = "sha256-q6BrgySLLZTrtWKQ36o1uFPQJEJA0YI3LoOgRBNwSPE=";
   };
 
   nativeBuildInputs = [ setuptools ];
