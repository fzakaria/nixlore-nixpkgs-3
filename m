From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avd-fw: 0.2 -> 0.2.1
Date: Sat, 02 Jan 2027 03:07:18 +0000
Message-ID: <610404.patch.ff4f92878513@nixpkgs.nixlore.dev>
In-Reply-To: <610404@nixpkgs.nixlore.dev>
References: <610404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610404/commits/ff4f9287851348300b3113c21b2caedb2a7cd2f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b7eda293fd549b826385849315b4e9e3f6a81f9)
---
 pkgs/by-name/av/avd-fw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avd-fw/package.nix b/pkgs/by-name/av/avd-fw/package.nix
index 06cd45997aae..44425b068b70 100644
--- a/pkgs/by-name/av/avd-fw/package.nix
+++ b/pkgs/by-name/av/avd-fw/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "avd-fw";
-  version = "0.2";
+  version = "0.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "AsahiLinux";
     repo = "avd-fw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ib8vn/PbBNv3BWPuWmRZ+dXEcPuJ21Wl+cynf0WPySc=";
+    hash = "sha256-bd+v0IrOI0QT88G1M+8ySfidihRpyF62CeLfiirCYKg=";
   };
 
   nativeBuildInputs = [
