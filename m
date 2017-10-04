From: "dupgit" <olivier.delhomme@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jansson-2.9 -> jansson-2.10
Date: Wed, 04 Oct 2017 20:24:43 +0000
Message-ID: <30095.patch.9ed21ec54b57@nixpkgs.nixlore.dev>
In-Reply-To: <30095@nixpkgs.nixlore.dev>
References: <30095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30095/commits/9ed21ec54b57d871a163f4a57ea479844bb530d6
X-GitHub-Login: dupgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version bump
---
 pkgs/development/libraries/jansson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/jansson/default.nix b/pkgs/development/libraries/jansson/default.nix
index 70ed2d00fead..2fbb2e3948ce 100644
--- a/pkgs/development/libraries/jansson/default.nix
+++ b/pkgs/development/libraries/jansson/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
-  name = "jansson-2.9";
+  name = "jansson-2.10";
 
   src = fetchurl {
     url = "http://www.digip.org/jansson/releases/${name}.tar.gz";
-    sha256 = "19fjgfwjfj99rqa3kf96x5rssj88siazggksgrikd6h4r9sd1l0a";
+    sha256 = "0iv4rxsnamqm3ldpg7dyhjq0x9cp023nc7ac820jdd3pwb8ml8bq";
   };
 
   meta = with stdenv.lib; {
