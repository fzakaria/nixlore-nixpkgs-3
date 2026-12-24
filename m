From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-mcp-server: 0.5.0 -> 0.5.1
Date: Thu, 24 Dec 2026 21:58:07 +0000
Message-ID: <607059.patch.8103c6942563@nixpkgs.nixlore.dev>
In-Reply-To: <607059@nixpkgs.nixlore.dev>
References: <607059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607059/commits/8103c69425638eee5841e0069ba43a0b709be062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-mcp-server/package.nix b/pkgs/by-name/in/influxdb-mcp-server/package.nix
index fc5d61866330..b0bebfaa920d 100644
--- a/pkgs/by-name/in/influxdb-mcp-server/package.nix
+++ b/pkgs/by-name/in/influxdb-mcp-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "influxdb-mcp-server";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "idoru";
     repo = "influxdb-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FGIN5nJToLjeZBCkfCVwvgaFQRN4CMX4PBiahYyRdiE=";
+    hash = "sha256-nbv3zbHm/FC+8/L3ts0pL8L9TbN6XceLjZmm1TJ1XpE=";
   };
 
-  npmDepsHash = "sha256-URhgF0qJodjqfU19PQL2+B2FIFmzt5G+zUg4x74Ncf8=";
+  npmDepsHash = "sha256-fRirxhvVKeX0YHQDUlTnXvcGo9DubolUeImQjGOCL9A=";
 
   dontNpmBuild = true;
 
