From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] netboxPlugins.netbox-diode: 1.19.2 -> 1.20.0
Date: Sat, 21 Nov 2026 12:32:50 +0000
Message-ID: <591265.patch.c5f063e4e90b@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/c5f063e4e90b7013c05237ff07f7406942621e88
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix
index 015b44edc9d7..718001ac9c38 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-diode/package.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netboxlabs-diode-netbox-plugin";
-  version = "1.19.2";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netboxlabs";
     repo = "diode-netbox-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2eAf9CpEwvPaKG/GzGLrUdJpUmTPWIg+2xChieJ5Y0k=";
+    hash = "sha256-RmvdxuGM5maAeOtG5Kwadv3CV2RG6Cl30ThQ9A5Ji8I=";
   };
 
   build-system = [ setuptools ];
