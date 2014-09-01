From: "Daniel Peebles" <pumpkingod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use a more permanent URL for the byacc version we're using
Date: Mon, 01 Sep 2014 18:25:07 +0000
Message-ID: <3924.patch.94cfcc2cadae@nixpkgs.nixlore.dev>
In-Reply-To: <3924@nixpkgs.nixlore.dev>
References: <3924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3924/commits/94cfcc2cadae99a31d23c6d7c2557db1146e8f3b
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other one is likely to change with every new release.
---
 pkgs/development/tools/parsing/byacc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/byacc/default.nix b/pkgs/development/tools/parsing/byacc/default.nix
index f3ec8225f1ca..8842c8723b1e 100644
--- a/pkgs/development/tools/parsing/byacc/default.nix
+++ b/pkgs/development/tools/parsing/byacc/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation {
   name = "byacc-1.9";
 
   src = fetchurl {
-    url = http://invisible-island.net/datafiles/release/byacc.tar.gz;
+    url = ftp://invisible-island.net/byacc/byacc-20140715.tgz;
     sha256 = "1rbzx5ipkvih9rjfdfv6310wcr6mxjbdlsh9zcv5aaz6yxxxil7c";
   };
 
