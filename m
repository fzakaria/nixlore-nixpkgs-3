From: "Sean Zicari" <sean.zicari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove .net from mirror URL.
Date: Mon, 06 Nov 2017 02:11:20 +0000
Message-ID: <31300.patch.3d8f6400ecc4@nixpkgs.nixlore.dev>
In-Reply-To: <31300@nixpkgs.nixlore.dev>
References: <31300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31300/commits/3d8f6400ecc45a70462a77f6989463b18e75a9ae
X-GitHub-Login: SeanZicari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xosview2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
index 3850a6b022e7..c8b658d4350e 100644
--- a/pkgs/tools/X11/xosview2/default.nix
+++ b/pkgs/tools/X11/xosview2/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "2.2.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge.net/xosview/${name}.tar.gz";
+    url = "mirror://sourceforge/xosview/${name}.tar.gz";
     sha256 = "3502e119a5305ff2396f559340132910807351c7d4e375f13b5c338404990406";
   };
 
