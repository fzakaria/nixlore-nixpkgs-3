From: "roblabla" <robinlambertz+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] letsencrypt: 0.0.0.dev20151123 -> 0.1.0
Date: Thu, 03 Dec 2015 19:58:49 +0000
Message-ID: <11440.patch.0c1ac37dc7cc@nixpkgs.nixlore.dev>
In-Reply-To: <11440@nixpkgs.nixlore.dev>
References: <11440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11440/commits/0c1ac37dc7cc59f826190e6577285c530fd6635e
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/letsencrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/letsencrypt/default.nix b/pkgs/tools/admin/letsencrypt/default.nix
index 8e818aee9cf8..5481ad3aaf70 100644
--- a/pkgs/tools/admin/letsencrypt/default.nix
+++ b/pkgs/tools/admin/letsencrypt/default.nix
@@ -3,9 +3,9 @@
 let
   src = fetchurl {
     url = "https://github.com/letsencrypt/letsencrypt/archive/v${version}.tar.gz";
-    sha256 = "00p94pmli4lr5l3vqi11374p9jxiqir1ygx89zgfm4db47srx41z";
+    sha256 = "056y5bsmpc4ya5xxals4ypzsm927j6n5kwby3bjc03sy3sscf6hw";
   };
-  version = "0.0.0.dev20151123";
+  version = "0.1.0";
   acme = pythonPackages.buildPythonPackage rec {
     name = "acme-${version}";
     inherit src version;
