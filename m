From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Cosmetic.
Date: Tue, 04 Feb 2014 14:23:48 +0000
Message-ID: <1672.patch.b5d9c7b8269b@nixpkgs.nixlore.dev>
In-Reply-To: <1672@nixpkgs.nixlore.dev>
References: <1672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1672/commits/b5d9c7b8269b2cb8a5dd538d1917846c0e448ab7
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serfdom/default.nix | 54 ++++++++++++++++----------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index 872356dab17a..c8cc4b98ef45 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -4,57 +4,57 @@ let
   inherit (builtins) attrNames listToAttrs getAttr;
   goDeps = [
     {
-      dir = "github.com/hashicorp";
-      name = "serf";
-      rev = "21113c8207d8e02b7ff738c9be80fcaabf67251d";
+      dir    = "github.com/hashicorp";
+      name   = "serf";
+      rev    = "21113c8207d8e02b7ff738c9be80fcaabf67251d";
       sha256 = "10lmgb0caffp0x02nriahyfq9p6qkhr8carfq38m8cjxqxs2v0nk";
     }
     {
-      dir = "github.com/armon";
-      name = "go-metrics";
-      rev = "8ceaed1d0bc3a25db6e65e79ee4f895013313c17";
+      dir    = "github.com/armon";
+      name   = "go-metrics";
+      rev    = "8ceaed1d0bc3a25db6e65e79ee4f895013313c17";
       sha256 = "1yzajmx26br4812m9gz4v7qj6fcmhg4a9jz9l3i20hh2x06srmpg";
     }
     {
-      dir = "github.com/hashicorp";
-      name = "logutils";
-      rev = "8e0820fe7ac5eb2b01626b1d99df47c5449eb2d8";
+      dir    = "github.com/hashicorp";
+      name   = "logutils";
+      rev    = "8e0820fe7ac5eb2b01626b1d99df47c5449eb2d8";
       sha256 = "184lnn7x1v3xvj6zz1rg9s0252wkkd59kij2iyrrm7y80bym2jys";
     }
     {
-      dir = "github.com/hashicorp";
-      name = "memberlist";
-      rev = "825ad4aca57c7323e8dadde149bfdec9d9621ffe";
+      dir    = "github.com/hashicorp";
+      name   = "memberlist";
+      rev    = "825ad4aca57c7323e8dadde149bfdec9d9621ffe";
       sha256 = "0mm0hm2kncafq5ml58ki7ilh3b47ni0w19n50ilahhhm4lsfry7z";
     }
     {
-      dir = "github.com/ugorji";
-      name = "go";
-      rev = "cdeae7b76625959e4164eab9eb303087a794f2cc";
+      dir    = "github.com/ugorji";
+      name   = "go";
+      rev    = "cdeae7b76625959e4164eab9eb303087a794f2cc";
       sha256 = "0pcjlbhp6vxnksy12rav6c8bvi2v010407l5hibxqdvnampvhlkb";
     }
     {
-      dir = "github.com/mitchellh";
-      name = "cli";
-      rev = "69f0b65ce53b27f729b1b807b88dc88007f41dd3";
+      dir    = "github.com/mitchellh";
+      name   = "cli";
+      rev    = "69f0b65ce53b27f729b1b807b88dc88007f41dd3";
       sha256 = "0hnnqd8vg5ca2hglkrj141ba2akdh7crl2lsrgz8d6ipw6asszx3";
     }
     {
-      dir = "github.com/armon";
-      name = "mdns";
-      rev = "17be83de467449f38a8395c30534a9cf0c03e5ea";
+      dir    = "github.com/armon";
+      name   = "mdns";
+      rev    = "17be83de467449f38a8395c30534a9cf0c03e5ea";
       sha256 = "1fhb6vldclgdx9aqqh1gl87cl5sw3nbq9b7mibkljhbk3cdajyxn";
     }
     {
-      dir = "github.com/miekg";
-      name = "dns";
-      rev = "5eec7f362c392f0a7eaadea69b13667d665feb82";
+      dir    = "github.com/miekg";
+      name   = "dns";
+      rev    = "5eec7f362c392f0a7eaadea69b13667d665feb82";
       sha256 = "0irlzhd78qmn3lyfbkxmwajv0mm6jp6x0cg7hb9hyj6d01ynlv09";
     }
     {
-      dir = "github.com/mitchellh";
-      name = "mapstructure";
-      rev = "57bb2fa7a7e00b26c80e4c4b0d4f15a210d94039";
+      dir    = "github.com/mitchellh";
+      name   = "mapstructure";
+      rev    = "57bb2fa7a7e00b26c80e4c4b0d4f15a210d94039";
       sha256 = "13lvd5vw8y6h5zl3samkrb7237kk778cky7k7ys1cm46mfd957zy";
     }
   ];
