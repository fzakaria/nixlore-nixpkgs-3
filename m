From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.grpcio-tools: 1.85.1 -> 1.86.0
Date: Sun, 13 Dec 2026 23:22:43 +0000
Message-ID: <602114.patch.8e7a21a81a1f@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114/commits/8e7a21a81a1fc0369a76bf33799b758d0a11d719
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
index 2cef8e2c9b64..5024614a182e 100644
--- a/pkgs/development/python-modules/grpcio-tools/default.nix
+++ b/pkgs/development/python-modules/grpcio-tools/default.nix
@@ -13,13 +13,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-tools";
-  version = "1.85.1";
+  version = "1.86.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_tools";
     inherit version;
-    hash = "sha256-1vHuIToH3pRiyQ7l3r5KeN/yAwag+zlKZdSLL5T+MaE=";
+    hash = "sha256-LwKiJWpllVj3bdBCF6gQZpaD0VZfRwTSaUWZo6aiNGQ=";
   };
 
   postPatch = ''
