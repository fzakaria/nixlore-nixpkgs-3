From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eyed3: 0.9.9 -> 0.9.11
Date: Mon, 14 Dec 2026 06:46:49 +0000
Message-ID: <602221.patch.0f2c7d850c8b@nixpkgs.nixlore.dev>
In-Reply-To: <602221@nixpkgs.nixlore.dev>
References: <602221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602221/commits/0f2c7d850c8b427fa6ce4f65fae2ec0b2dbad276
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eyed3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eyed3/default.nix b/pkgs/development/python-modules/eyed3/default.nix
index 56fdbb9cc594..73ca86088b59 100644
--- a/pkgs/development/python-modules/eyed3/default.nix
+++ b/pkgs/development/python-modules/eyed3/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.9.9";
+  version = "0.9.11";
   pname = "eyed3";
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "nicfit";
     repo = "eyeD3";
     tag = "v${version}";
-    hash = "sha256-Brtxi0B52kvSU12va5X+KNtNV9cyK2TUefyZYZI87JQ=";
+    hash = "sha256-/Ve2W91GpDZrNtPeXKlWvgI+9z6qSNCzC+rXpBXoo/g=";
   };
 
   build-system = [ setuptools ];
