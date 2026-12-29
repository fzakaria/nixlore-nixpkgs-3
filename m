From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhubbub: 0.3.8 -> 0.4.0
Date: Tue, 29 Dec 2026 01:37:15 +0000
Message-ID: <608769.patch.2cba26e6d634@nixpkgs.nixlore.dev>
In-Reply-To: <608769@nixpkgs.nixlore.dev>
References: <608769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608769/commits/2cba26e6d634bf318ec7dbdb807108efc202b82e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhubbub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhubbub/package.nix b/pkgs/by-name/li/libhubbub/package.nix
index f1bd24000aad..d071c08734f6 100644
--- a/pkgs/by-name/li/libhubbub/package.nix
+++ b/pkgs/by-name/li/libhubbub/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhubbub";
-  version = "0.3.8";
+  version = "0.4.0";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libhubbub-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-isHm9fPUjAUUHVk5FxlTQpDFnNAp78JJ60/brBAs1aU=";
+    hash = "sha256-G7IdCUGjT3UCYppQ1XzCc6Dy5+4qMrgynU76mA0l1Zg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
