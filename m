From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlcipher3: 0.6.5 -> 0.7.0
Date: Thu, 24 Dec 2026 13:25:56 +0000
Message-ID: <606915.patch.a02cca42206f@nixpkgs.nixlore.dev>
In-Reply-To: <606915@nixpkgs.nixlore.dev>
References: <606915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606915/commits/a02cca42206f100657c3e235e5e47a33eb5e4904
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlcipher3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
index f0dd309bbe45..e40005143c78 100644
--- a/pkgs/development/python-modules/sqlcipher3/default.nix
+++ b/pkgs/development/python-modules/sqlcipher3/default.nix
@@ -8,7 +8,7 @@
 }:
 let
   pname = "sqlcipher3";
-  version = "0.6.5";
+  version = "0.7.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -16,7 +16,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Nop38byPaluIp7B3S89oHcgSdRGUhyejWSI2Ke/Z1jQ=";
+    hash = "sha256-cV3KJRYjfNBRGwuh4U7CCRyzK/fwtZiLBBFbT5CNS2Y=";
   };
 
   postPatch = ''
