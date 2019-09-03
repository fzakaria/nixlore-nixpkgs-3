From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 11.1.4 -> 11.2.4
Date: Tue, 03 Sep 2019 17:00:11 +0000
Message-ID: <68017.patch.14d4e24cecdb@nixpkgs.nixlore.dev>
In-Reply-To: <68017@nixpkgs.nixlore.dev>
References: <68017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68017/commits/14d4e24cecdbd9a2856fc6266e3c825d115d8ac6
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

https://github.com/jgraph/drawio-desktop/releases/tag/v11.2.4
https://github.com/jgraph/drawio/blob/v11.2.4/ChangeLog

Most salient change: fixes crash after print
---
 pkgs/applications/graphics/drawio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
index 3f922530e73e..4ec9d3d6191a 100644
--- a/pkgs/applications/graphics/drawio/default.nix
+++ b/pkgs/applications/graphics/drawio/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "drawio";
-  version = "11.1.4";
+  version = "11.2.4";
 
   src = fetchurl {
     url = "https://github.com/jgraph/drawio-desktop/releases/download/v${version}/draw.io-x86_64-${version}.rpm";
-    sha256 = "0ca8wkkdr7kbb8il84nq05qgd5ykjq15fdv9432wr5p9xmqixz1q";
+    sha256 = "0nkbl5vppa695wg5hcr8bddsfih31ldscrar0g3rhlypp4ljlcxr";
   };
 
   nativeBuildInputs = [
