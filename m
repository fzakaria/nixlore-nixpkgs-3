From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitarray: 3.10.1 -> 3.13.0
Date: Thu, 10 Sep 2026 19:17:04 +0000
Message-ID: <561978.patch.262dc3e4f247@nixpkgs.nixlore.dev>
In-Reply-To: <561978@nixpkgs.nixlore.dev>
References: <561978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561978/commits/262dc3e4f247fcb1f82343e9f243a240259812fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitarray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitarray/default.nix b/pkgs/development/python-modules/bitarray/default.nix
index 38d1cb9c6296..4fff490a7bb5 100644
--- a/pkgs/development/python-modules/bitarray/default.nix
+++ b/pkgs/development/python-modules/bitarray/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "bitarray";
-  version = "3.10.1";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wz5IkGQHqz0O25bMWrKlmb2l3QRwTrzZs+Du3OcxDgo=";
+    hash = "sha256-sCKlMfEBDgH51zNnYCQ0KWhPBeJJnVxMLOKe2wjzDlM=";
   };
 
   build-system = [ setuptools ];
