From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-client-cache: 0.15.0 -> 0.15.2
Date: Tue, 22 Dec 2026 23:12:59 +0000
Message-ID: <606196.patch.da64de74578b@nixpkgs.nixlore.dev>
In-Reply-To: <606196@nixpkgs.nixlore.dev>
References: <606196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606196/commits/da64de74578bbbe4e596e7384ad5b462eb9c045f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
