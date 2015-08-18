From: "ro6" <ro6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urweb: 20150214 -> 20150520
Date: Tue, 18 Aug 2015 00:08:04 +0000
Message-ID: <9311.patch.15ef1f3a7ef8@nixpkgs.nixlore.dev>
In-Reply-To: <9311@nixpkgs.nixlore.dev>
References: <9311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9311/commits/15ef1f3a7ef86a50a73de3dee9e16ef5598b32bf
X-GitHub-Login: ro6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/urweb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
index 6d5b49da0669..bc1f9a9043d7 100644
--- a/pkgs/development/compilers/urweb/default.nix
+++ b/pkgs/development/compilers/urweb/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "urweb";
-  version = "20150214";
+  version = "20150520";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://www.impredicative.com/ur/${name}.tgz";
-    sha256 = "f7b7587fe72c04f14581ded11588777f7bb61e392634966cc0354e13d69f236d";
+    sha256 = "06pl6z4sh5fvh72drz4bp70yynr4i1rawc97ww5wag8976dirwrm";
   };
 
   buildInputs = [ stdenv.cc file openssl mlton mysql postgresql sqlite ];
