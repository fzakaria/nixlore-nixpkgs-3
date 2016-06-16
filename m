From: "Nahum Shalman" <nshalman@omniti.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shfmt: 2016-06-15 -> 2016-06-16
Date: Thu, 16 Jun 2016 13:57:35 +0000
Message-ID: <16272.patch.6e535df99a6d@nixpkgs.nixlore.dev>
In-Reply-To: <16272@nixpkgs.nixlore.dev>
References: <16272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16272/commits/6e535df99a6d6a6853755028250fd9d53667855c
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other improvements the author fixed mvdan/sh#13
---
 pkgs/tools/text/shfmt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/shfmt/default.nix b/pkgs/tools/text/shfmt/default.nix
index 1c6dede0c54c..aef12ed97439 100644
--- a/pkgs/tools/text/shfmt/default.nix
+++ b/pkgs/tools/text/shfmt/default.nix
@@ -2,8 +2,8 @@
 
 buildGoPackage rec {
   name = "shfmt-${version}";
-  version = "2016-06-15";
-  rev = "233b276a55cdd4aaa4625893255382993bbb0533";
+  version = "2016-06-16";
+  rev = "8add0072d6abdc892e4617c95e8bba21ebe0beeb";
 
   goPackagePath = "github.com/mvdan/sh";
 
@@ -11,7 +11,7 @@ buildGoPackage rec {
     owner = "mvdan";
     repo = "sh";
     inherit rev;
-    sha256 = "09rq99gw2g6az6dmdg82nql8zp3c3mrqavqwvx76dirabzjhsbj6";
+    sha256 = "1m2lkcw6m5gdqjp17m01d822cj1p04qk6hm9m94ni2x19f16qs8m";
   };
 
   meta = with stdenv.lib; {
