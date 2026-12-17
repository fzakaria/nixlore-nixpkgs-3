From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miniflux: 1.2.0 -> 1.3.0
Date: Thu, 17 Dec 2026 04:58:40 +0000
Message-ID: <603512.patch.df9a56164339@nixpkgs.nixlore.dev>
In-Reply-To: <603512@nixpkgs.nixlore.dev>
References: <603512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603512/commits/df9a561643390c28cbc3f733e335c4c32eec2883
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniflux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
index e07301cc3af7..769d968e6c5d 100644
--- a/pkgs/development/python-modules/miniflux/default.nix
+++ b/pkgs/development/python-modules/miniflux/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "miniflux";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "python-client";
     tag = version;
-    hash = "sha256-XoC/myyIV7t9QZJancPj7+D9r6Bj+ar5vzPqQgL4iYM=";
+    hash = "sha256-zM/CrmFrdxrl2ilZHqDBfOHKmvEdwLAMXIOCRqgGFJ0=";
   };
   build-system = [ setuptools ];
 
