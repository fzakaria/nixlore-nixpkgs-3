From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] restic: 0.9.4 -> 0.9.5 (#60156)
Date: Fri, 07 Jun 2019 11:55:30 +0000
Message-ID: <62822.patch.8c6c85de4d5f@nixpkgs.nixlore.dev>
In-Reply-To: <62822@nixpkgs.nixlore.dev>
References: <62822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62822/commits/8c6c85de4d5fcf7dfd67dde4da644b0bc3723aa5
X-GitHub-Login: Veske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5847b2a5901d292a6a1214c77c1b34d2526292f3)
---
 pkgs/tools/backup/restic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
index 7b039f93a039..da44e389bdd5 100644
--- a/pkgs/tools/backup/restic/default.nix
+++ b/pkgs/tools/backup/restic/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "restic-${version}";
-  version = "0.9.4";
+  version = "0.9.5";
 
   goPackagePath = "github.com/restic/restic";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner = "restic";
     repo = "restic";
     rev = "v${version}";
-    sha256 = "15lx01w46bwn3hjwpmm8xy71m7ml9wdwddbbfvmk5in61gv1acr5";
+    sha256 = "1bhn3xwlycpnjg2qbqblwxn3apj43lr5cakgkmrblk13yfwfv5xv";
   };
 
   buildPhase = ''
