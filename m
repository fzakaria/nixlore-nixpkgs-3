From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.grpcio: 1.86.0 -> 1.86.1
Date: Sun, 27 Dec 2026 00:45:02 +0000
Message-ID: <607833.patch.e8b1aed995cd@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/e8b1aed995cdf4044a70ac1ee72538655ca535b8
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grpc/grpc/releases/tag/v1.86.1
---
 pkgs/development/python-modules/grpcio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 36acce724ea9..770969e5a84a 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -20,12 +20,12 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio";
-  version = "1.86.0";
+  version = "1.86.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Kr/w2fxN3xi5zFrZxkZAZerdgWbb91LKgyH2mTIXOXU=";
+    hash = "sha256-RkWOtuseElUvFP1u8tacqxgpgoByVT1B/rC6TsASjOg=";
   };
 
   postPatch = ''
