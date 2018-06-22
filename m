From: "Andrea Bedini" <andrea@kzn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecs-agent: 1.14.0 -> 1.18.0
Date: Fri, 22 Jun 2018 05:33:49 +0000
Message-ID: <42359.patch.2c6293fb0f03@nixpkgs.nixlore.dev>
In-Reply-To: <42359@nixpkgs.nixlore.dev>
References: <42359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42359/commits/2c6293fb0f036d4363e5777af9c600d7c72939f5
X-GitHub-Login: andreabedini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/ecs-agent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/ecs-agent/default.nix b/pkgs/applications/virtualization/ecs-agent/default.nix
index 5b3610243be0..711838b29447 100644
--- a/pkgs/applications/virtualization/ecs-agent/default.nix
+++ b/pkgs/applications/virtualization/ecs-agent/default.nix
@@ -3,7 +3,7 @@
 buildGoPackage rec {
   name    = "${pname}-${version}";
   pname   = "amazon-ecs-agent";
-  version = "1.14.0";
+  version = "1.18.0";
 
   goPackagePath = "github.com/aws/${pname}";
   subPackages   = [ "agent" ];
@@ -12,7 +12,7 @@ buildGoPackage rec {
     rev    = "v${version}";
     owner  = "aws";
     repo   = pname;
-    sha256 = "12c8l0x8pm883rlbdr1m07r0kjkzggkfz35cjqz8pzyr5ymjdrc3";
+    sha256 = "1l6c2if6wpjmq2hh6k818w38s1rsbwgd6igqy948dwcrb1g1mixr";
   };
 
   meta = with stdenv.lib; {
