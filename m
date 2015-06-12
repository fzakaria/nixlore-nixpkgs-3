From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pretty done
Date: Fri, 12 Jun 2015 13:14:27 +0000
Message-ID: <8309.patch.dd7e85d4c22d@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/dd7e85d4c22d00f1e6c5fcc68d7c89856e47ef21
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-infinite-black/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/the-infinite-black/default.nix b/pkgs/games/the-infinite-black/default.nix
index 84855d9fad7e..b449b14ab77f 100644
--- a/pkgs/games/the-infinite-black/default.nix
+++ b/pkgs/games/the-infinite-black/default.nix
@@ -9,7 +9,7 @@ let
       name = "the-infinite-black";
 
       src = 
-        if stdenv.system == "x86_64-linux"
+        if stdenv.system == "x86_64-linux" 
           then
             fetchurl {
               url = "https://files.spellbook.com/download/tib-unity-linux.zip";
@@ -71,7 +71,7 @@ let
     };
 in
   makeConfortable { 
-      deriv = tib;
-      bin = "tib-unity-linux.x86_64";
-      resources = "lib";
+    deriv = tib;
+    bin = "tib-unity-linux.x86_64";
+    resources = "lib";
   }   
