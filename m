From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: 5.9.99 -> 5.10.01
Date: Tue, 29 Dec 2026 10:12:23 +0000
Message-ID: <608868.patch.3c7c3d0d42b3@nixpkgs.nixlore.dev>
In-Reply-To: <608868@nixpkgs.nixlore.dev>
References: <608868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608868/commits/3c7c3d0d42b3fc8e3dda3a8c79ad751cb2b60f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index d99af012fe54..a5f2a63b3476 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "masterpdfeditor";
-  version = "5.9.99";
+  version = "5.10.01";
 
   src =
     let
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
         aarch64-linux = makeUrls "https://code-industry.net/public/master-pdf-editor-${finalAttrs.version}-qt5.arm64.tar.gz";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-ksVuJyuImstESVwHUmOUv6aERosg6g5bSsRvPSf5EVM=";
-        aarch64-linux = "sha256-IxWYzb1assCMBNjj5VZbfuhkzVrMpU5Oz/N+kd4CxHw=";
+        x86_64-linux = "sha256-hnbHR86BaUKSndzhZ9h0hsK+1mYLprQhfO0L02SSA4M=";
+        aarch64-linux = "sha256-XRQTzKyDIUXy/SO7LqTODqUeVJCvGJIQ4ICmoN2HG60=";
       };
     };
 
