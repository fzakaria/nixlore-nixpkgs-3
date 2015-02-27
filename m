From: "sxv" <sujay.vennam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] indents to spaces
Date: Fri, 27 Feb 2015 11:09:48 +0000
Message-ID: <6585.patch.b2b7c603dabb@nixpkgs.nixlore.dev>
In-Reply-To: <6585@nixpkgs.nixlore.dev>
References: <6585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6585/commits/b2b7c603dabb560ebbff1979bc33ed618b2480ec
X-GitHub-Login: sxv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/wmutils-core/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/wmutils-core/default.nix b/pkgs/tools/X11/wmutils-core/default.nix
index c585c8a69d67..984c065dbcf5 100644
--- a/pkgs/tools/X11/wmutils-core/default.nix
+++ b/pkgs/tools/X11/wmutils-core/default.nix
@@ -12,13 +12,13 @@ stdenv.mkDerivation rec {
   buildInputs = [ libxcb ];
 
   makeFlags = [ "PREFIX=$out" ];
-  
+
   installFlags = [ "PREFIX=$out" ];
 
   meta = with lib; {
     description = "Set of window manipulation tools";
     homepage = https://github.com/wmutils/core;
-	license = stdenv.lib.licenses.isc;
-	platforms = platforms.unix;
+    license = stdenv.lib.licenses.isc;
+    platforms = platforms.unix;
   };
 }
