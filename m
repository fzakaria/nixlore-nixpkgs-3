From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] linuxkit: update
Date: Thu, 21 Sep 2017 06:10:22 +0000
Message-ID: <29628.patch.b792911b09ae@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/b792911b09ae487cd0fd13311c68e6213da4ff68
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/linuxkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
index 71bc3b87a7ac..2f24a00ec180 100644
--- a/pkgs/development/tools/misc/linuxkit/default.nix
+++ b/pkgs/development/tools/misc/linuxkit/default.nix
@@ -2,8 +2,8 @@
 
 buildGoPackage rec {
   name = "linuxkit-${version}";
-  version = "2017-07-08";
-  rev = "8ca19a84d5281b1b15c7a48c21e5786943b47f1c";
+  version = "2017-09-08";
+  rev = "c793ea973cdfb98888d9d972d567cb988936263a";
 
   goPackagePath = "github.com/linuxkit/linuxkit";
 
@@ -11,7 +11,7 @@ buildGoPackage rec {
     owner = "linuxkit";
     repo = "linuxkit";
     inherit rev;
-    sha256 = "150y7hnjhi81iik7np27y5466ldaackq72mpi7vmybbl7vr1wgw4";
+    sha256 = "1bncj7hbwhmsl53qdh0zhkxrr4irchh92nh5i9ydisp23qzfkzh1";
   };
 
   subPackages = [ "src/cmd/linuxkit" ];
