From: "Erich Ocean" <erich.ocean@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update pkgs/servers/nosql/redis/default.nix
Date: Mon, 21 Jan 2013 23:28:23 +0000
Message-ID: <275.patch.8e7eb20802c3@nixpkgs.nixlore.dev>
In-Reply-To: <275@nixpkgs.nixlore.dev>
References: <275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275/commits/8e7eb20802c3fa3fa2d2b3befe0defcb7b285fa7
X-GitHub-Login: erichocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to redis 2.6.9
---
 pkgs/servers/nosql/redis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index aa25b49e5811..c8092361593f 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "redis";
-  version = "2.4.7";
+  version = "2.6.9";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "http://redis.googlecode.com/files/redis-2.4.7.tar.gz";
-    sha256 = "f91956377b7ff23cc23e0c8758e0b873032f36545c61d88436ebb741bf4dd5e1";
+    url = "http://redis.googlecode.com/files/redis-2.6.9.tar.gz";
+    sha256 = "4d967eff2038aebea33875d17e85ed67179df6505df68529a622f7836d1c7489";
   };
 
   makeFlags = "PREFIX=$(out)";
