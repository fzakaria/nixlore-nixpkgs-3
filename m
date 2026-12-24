From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] nspr: 4.40 -> 4.41
Date: Thu, 24 Dec 2026 09:41:33 +0000
Message-ID: <606832.patch.74fab448653c@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/74fab448653cb18c9ca68563dc965de8cef2cc51
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094133.K0tHChqk_XoYjIHiUe-2lrENbTofdOSf-bmEah5yP2M@z>

https://github.com/mozilla/nspr/releases/tag/NSPR_4_41_RTM

(cherry picked from commit 8730c5f00054b42d8072adbdd5a7eff4f337d0b2)
---
 pkgs/by-name/ns/nspr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 9784147f643b..681a8d373847 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nspr";
-  version = "4.40";
+  version = "4.41";
 
   src = fetchurl {
     url = "mirror://mozilla/nspr/releases/v${finalAttrs.version}/src/nspr-${finalAttrs.version}.tar.gz";
-    hash = "sha256-wMGITGJ/Pbeng/fHMUxpUiayBDaWeR0VUZ5+BXjBm9w=";
+    hash = "sha256-xWK43f6TcEt9wHe+AT8BRI/cbBJLGCHA8QRxpxyy6eY=";
   };
 
   patches = [
