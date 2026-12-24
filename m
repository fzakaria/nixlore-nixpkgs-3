From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-client-cache: 0.15.0 -> 0.15.2
Date: Thu, 24 Dec 2026 21:36:56 +0000
Message-ID: <607049.patch.a741605cfea0@nixpkgs.nixlore.dev>
In-Reply-To: <607049@nixpkgs.nixlore.dev>
References: <607049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607049/commits/a741605cfea0798ee43e4ef6c7c1070cd2c2b8ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da64de74578bbbe4e596e7384ad5b462eb9c045f)
---
 .../python-modules/aiohttp-client-cache/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
index 18b2d92744f5..337175bc3a10 100644
--- a/pkgs/development/python-modules/aiohttp-client-cache/default.nix
+++ b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
@@ -21,13 +21,13 @@
 
 buildPythonPackage rec {
   pname = "aiohttp-client-cache";
-  version = "0.15.0";
+  version = "0.15.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "aiohttp_client_cache";
     inherit version;
-    hash = "sha256-Jk+n1pvNsuT+mZTn9Bq17sfLuipfXiYNRE0AL5Ym43Q=";
+    hash = "sha256-pPqO4DmYnmYIQMrKHKINxdqiqf7h+Jp0TQetK0x6muM=";
   };
 
   build-system = [ hatchling ];
