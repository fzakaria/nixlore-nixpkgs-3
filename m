From: "Matthias C. M. Troffaes" <matthias.troffaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosmore: r30811 -> r31801, fix sha256
Date: Mon, 07 Dec 2015 14:52:55 +0000
Message-ID: <11524.patch.b789856ce3bb@nixpkgs.nixlore.dev>
In-Reply-To: <11524@nixpkgs.nixlore.dev>
References: <11524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11524/commits/b789856ce3bb4029d24acf90c321d0f36d4971f9
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gosmore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gosmore/default.nix b/pkgs/applications/misc/gosmore/default.nix
index 43631ecdb249..67c21aea9e6f 100644
--- a/pkgs/applications/misc/gosmore/default.nix
+++ b/pkgs/applications/misc/gosmore/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchsvn, libxml2, gtk, curl, pkgconfig } :
 
 let
-  version = "30811";
+  version = "31801";
 in
 stdenv.mkDerivation {
   name = "gosmore-r${version}";
   src = fetchsvn {
     url = http://svn.openstreetmap.org/applications/rendering/gosmore;
-    sha256 = "0d8ddfa0nhz51ambwj9y5jjbizl9y9w44sviisk3ysqvn8q0phds";
+    sha256 = "0i6m3ikavsaqhfy18sykzq0cflw978nr4fhg18hawndcmr45v5zj";
     rev = "${version}";
   };
 
