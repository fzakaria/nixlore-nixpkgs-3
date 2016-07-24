From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst-python: 1.8.1 -> 1.8.2
Date: Sun, 24 Jul 2016 18:11:54 +0000
Message-ID: <17239.patch.7a096fad7f8b@nixpkgs.nixlore.dev>
In-Reply-To: <17239@nixpkgs.nixlore.dev>
References: <17239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17239/commits/7a096fad7f8beee3de933d4b42bdbef59d9dca48
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aligns version numbers with the rest of GStreamer in nixpkgs.
---
 pkgs/development/libraries/gstreamer/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/python/default.nix b/pkgs/development/libraries/gstreamer/python/default.nix
index d360ae8bc1f2..53e094f7ce75 100644
--- a/pkgs/development/libraries/gstreamer/python/default.nix
+++ b/pkgs/development/libraries/gstreamer/python/default.nix
@@ -4,14 +4,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gst-python-1.8.1";
+  name = "gst-python-1.8.2";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-python/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "160ah5rpy4n8p1mhbf545rcv7rbq0i17xl7q5hmivf4w5yvvz8vn";
+    sha256 = "15sdfa6lq5pswvi09vk51cs30yf8wr2rlm9myhb4q0c2jhiial2g";
   };
 
   patches = [ ./different-path-with-pygobject.patch ];
