From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tplink-omada-client: 1.5.14 -> 1.5.15
Date: Tue, 15 Dec 2026 14:49:48 +0000
Message-ID: <602798.patch.ca1a4ea96511@nixpkgs.nixlore.dev>
In-Reply-To: <602798@nixpkgs.nixlore.dev>
References: <602798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602798/commits/ca1a4ea96511afb939f9d8f75c3b9bea34c9288b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tplink-omada-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tplink-omada-client/default.nix b/pkgs/development/python-modules/tplink-omada-client/default.nix
index cb6dda01065a..3229a3d2c872 100644
--- a/pkgs/development/python-modules/tplink-omada-client/default.nix
+++ b/pkgs/development/python-modules/tplink-omada-client/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tplink-omada-client";
-  version = "1.5.14";
+  version = "1.5.15";
   pyproject = true;
 
   src = fetchPypi {
     pname = "tplink_omada_client";
     inherit (finalAttrs) version;
-    hash = "sha256-VFQssY0Ax+GZFEoP6nSvDUk0dissJd2bpwLvBJU0v7E=";
+    hash = "sha256-NmCBbUUnI1Cn4f3MtbBil3/L4bbc9X+lGCXo4K+B5L8=";
   };
 
   build-system = [ hatchling ];
