From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ip2location: 8.11.0 -> 8.12.0
Date: Sat, 19 Dec 2026 08:20:51 +0000
Message-ID: <604570.patch.0975e89e7a24@nixpkgs.nixlore.dev>
In-Reply-To: <604570@nixpkgs.nixlore.dev>
References: <604570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604570/commits/0975e89e7a249d9efbb9fc6bf427d85bbe677a54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ip2location/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ip2location/default.nix b/pkgs/development/python-modules/ip2location/default.nix
index 3e7f6cca4f5c..41f2401b6982 100644
--- a/pkgs/development/python-modules/ip2location/default.nix
+++ b/pkgs/development/python-modules/ip2location/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ip2location";
-  version = "8.11.0";
+  version = "8.12.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-REFJp0H2V113Ec9UFM+4HwxE+DDi6Uq5aNdGZfi6qjE=";
+    hash = "sha256-PhFM3nurdDKDK4jL52ps7oNbNIdCGXh4XJa4eJXmULg=";
   };
 
   build-system = [ setuptools ];
