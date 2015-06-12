From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] forgot license
Date: Fri, 12 Jun 2015 13:14:29 +0000
Message-ID: <8309.patch.d61a03a3fd41@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/d61a03a3fd4151d93d951a93680273fe7c8d7888
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-infinite-black/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/the-infinite-black/default.nix b/pkgs/games/the-infinite-black/default.nix
index 2b52f326c165..de71c2c6153a 100644
--- a/pkgs/games/the-infinite-black/default.nix
+++ b/pkgs/games/the-infinite-black/default.nix
@@ -34,6 +34,7 @@ let
       meta =
         { 
           description = "Interesting, free (as in free beer) and very active space-based MMO.";
+          license = stdenv.lib.licenses.unfree;
         };
     };
 
