From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbrowse: 4.3.0 -> 4.3.1
Date: Fri, 25 Dec 2026 23:22:50 +0000
Message-ID: <607436.patch.43570eb93e8f@nixpkgs.nixlore.dev>
In-Reply-To: <607436@nixpkgs.nixlore.dev>
References: <607436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607436/commits/43570eb93e8f74529faf72f87847b1946fc371a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbrowse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jb/jbrowse/package.nix b/pkgs/by-name/jb/jbrowse/package.nix
index 004929ed6bf6..6ff34e0dc4bb 100644
--- a/pkgs/by-name/jb/jbrowse/package.nix
+++ b/pkgs/by-name/jb/jbrowse/package.nix
@@ -6,10 +6,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "jbrowse";
-  version = "4.3.0";
+  version = "4.3.1";
   src = fetchurl {
     url = "https://github.com/GMOD/jbrowse-components/releases/download/v${finalAttrs.version}/jbrowse-desktop-v${finalAttrs.version}-linux.AppImage";
-    sha256 = "sha256-8d/nF2e92BLYzlw7MfLon+dWZnwnoIFCLy+gTGA1E14=";
+    sha256 = "sha256-MEdPC498zJpy61hPwlEi+5/+ZNzF8dndcq+H5lnuzzs=";
   };
 
   unshareIpc = false;
