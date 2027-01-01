From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stuffbin: 1.3.0 -> 1.4.0
Date: Fri, 01 Jan 2027 00:37:04 +0000
Message-ID: <609997.patch.57da39757044@nixpkgs.nixlore.dev>
In-Reply-To: <609997@nixpkgs.nixlore.dev>
References: <609997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609997/commits/57da397570440e5ce1adc019344485143f27fd71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stuffbin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stuffbin/package.nix b/pkgs/by-name/st/stuffbin/package.nix
index 396b2354f640..944f423cffc9 100644
--- a/pkgs/by-name/st/stuffbin/package.nix
+++ b/pkgs/by-name/st/stuffbin/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGo126Module (finalAttrs: {
   pname = "stuffbin";
-  version = "1.3.0";
+  version = "1.4.0";
 
   vendorHash = null;
 
@@ -13,7 +13,7 @@ buildGo126Module (finalAttrs: {
     owner = "knadh";
     repo = "stuffbin";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dOlc/G2IiuMAN0LqiZtbpXLSYaOpe5cl1+cs3YhaAbg=";
+    sha256 = "sha256-ZxdvvzCaxlhBoC514/27dNk9Usb8va0mdDCO9CaX0nE=";
   };
 
   ldflags = [
