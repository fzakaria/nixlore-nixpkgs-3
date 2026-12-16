From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-rds20140815: 16.3.0 -> 16.4.2
Date: Wed, 16 Dec 2026 05:58:15 +0000
Message-ID: <603068.patch.31c641b758a5@nixpkgs.nixlore.dev>
In-Reply-To: <603068@nixpkgs.nixlore.dev>
References: <603068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603068/commits/31c641b758a5e7809182a6647eccadd987600e6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 0bd2b0ffc5a1..459eacb64b8d 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.3.0";
+  version = "16.4.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-wa3qRa1/sBUJwMgBmUWB/xK+x5OCxbuDyVnv9NPJ/H8=";
+    hash = "sha256-eZFT/KHxExWukj1gA2LJtU11gJubtsKZ6rEHPmyqbTc=";
   };
 
   build-system = [ setuptools ];
