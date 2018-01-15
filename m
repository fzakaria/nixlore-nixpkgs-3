From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libnet: fix packaging.
Date: Mon, 15 Jan 2018 06:42:53 +0000
Message-ID: <33886.patch.434ddab5cfc8@nixpkgs.nixlore.dev>
In-Reply-To: <33886@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886/commits/434ddab5cfc8a5fcf294e8f73113370594cfc0c0
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnet/1.1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libnet/1.1.nix b/pkgs/development/libraries/libnet/1.1.nix
index 2392b7c3ee7f..ba5a098f08ed 100644
--- a/pkgs/development/libraries/libnet/1.1.nix
+++ b/pkgs/development/libraries/libnet/1.1.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/sam-github/libnet;
     description = "Portable framework for low-level network packet construction";
-    licenses = [ licenses.bsd2 licenses.bsd3 ];
+    license = [ licenses.bsd2 licenses.bsd3 ];
     platforms = platforms.unix;
   };
 }
