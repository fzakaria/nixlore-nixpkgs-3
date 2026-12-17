From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caido-schema-proxy: 0.60.0 -> 0.60.1
Date: Thu, 17 Dec 2026 08:34:40 +0000
Message-ID: <603578.patch.4fc751614af7@nixpkgs.nixlore.dev>
In-Reply-To: <603578@nixpkgs.nixlore.dev>
References: <603578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603578/commits/4fc751614af7a1363b1505115ad302f0d250bc47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/caido-schema-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-schema-proxy/default.nix b/pkgs/development/python-modules/caido-schema-proxy/default.nix
index 8926c032df5c..e6e9732aab21 100644
--- a/pkgs/development/python-modules/caido-schema-proxy/default.nix
+++ b/pkgs/development/python-modules/caido-schema-proxy/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caido-schema-proxy";
-  version = "0.60.0";
+  version = "0.60.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "caido_schema_proxy";
     inherit (finalAttrs) version;
-    hash = "sha256-6XURx47NKB8EB6ThqYy+UttG/40PkITg1lc7/+2qBk8=";
+    hash = "sha256-OMdSNIUO89bRSeAODb9vM3Pogri+DcyWIGJ9/iu78Ys=";
   };
 
   build-system = [ hatchling ];
