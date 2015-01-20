From: "berdario" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] redis3.0.0-rc3
Date: Tue, 20 Jan 2015 13:44:39 +0000
Message-ID: <5867.patch.ef15f769feeb@nixpkgs.nixlore.dev>
In-Reply-To: <5867@nixpkgs.nixlore.dev>
References: <5867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5867/commits/ef15f769feeb1d184bf5aae8f3026907394afb7d
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/3.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/redis/3.0.nix b/pkgs/servers/nosql/redis/3.0.nix
index ccd5ccdb37fe..049639ad684f 100644
--- a/pkgs/servers/nosql/redis/3.0.nix
+++ b/pkgs/servers/nosql/redis/3.0.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  version = "3.0.0-rc2";
+  version = "3.0.0-rc3";
   name = "redis-${version}";
 
   src = fetchurl {
     url = "https://github.com/antirez/redis/archive/${version}.tar.gz";
-    sha256 = "3713194850e1b75fa01f17249a69e67636c1ad3f148fd15950d08d7a87bcf463";
+    sha256 = "1695fa532eafc14c95f45add5d8a71d07e0e87b5c8f06c29dfa06313322d27b7";
   };
 
   makeFlags = "PREFIX=$(out)";
