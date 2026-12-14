From: "Malpiszonekx4" <55206564+Malpiszonekx4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kilo: 7.8.27 -> 7.8.40
Date: Mon, 14 Dec 2026 18:13:26 +0000
Message-ID: <602420.patch.ead280b3f7ff@nixpkgs.nixlore.dev>
In-Reply-To: <602420@nixpkgs.nixlore.dev>
References: <602420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602420/commits/ead280b3f7ff8b2fede7fa8f9fff05f1ed28a44e
X-GitHub-Login: Malpiszonekx4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214181326.mz3U6lZ1FwkUBBjH6tturnxn-IpGajwy62S1KeTGj94@z>

---
 pkgs/by-name/ki/kilo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index b9830e59847e..228bb8005ba9 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -17,13 +17,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kilo";
-  version = "7.8.27";
+  version = "7.8.40";
 
   src = fetchFromGitHub {
     owner = "Kilo-Org";
     repo = "kilocode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xbCJNC8hLrX4lX+ECoTvdew7C+xONxhHVQdE6b3lxKM=";
+    hash = "sha256-qEnWdW77ZzZy/2O2R/bFQNKAuSN6j73zC7/Buq2PmqE=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -70,7 +70,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    outputHash = "sha256-Xhpd7CEUEzYm+A6oadupBflk1Lh72RGzAAxTPiiqcmE=";
+    outputHash = "sha256-MKbMWpCK69dgTPz4pMDQ9SwBAkEBlJc+30ufrK73dhg=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
