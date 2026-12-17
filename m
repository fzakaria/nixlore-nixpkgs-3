From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tplink-omada-client: 1.5.14 -> 1.5.15
Date: Thu, 17 Dec 2026 07:30:18 +0000
Message-ID: <603540.patch.2c2772e10729@nixpkgs.nixlore.dev>
In-Reply-To: <603540@nixpkgs.nixlore.dev>
References: <603540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603540/commits/2c2772e10729bd7d9ea476bbcea166054998e8e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MarkGodwin/tplink-omada-api/releases/tag/release%2Fv1.5.15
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
