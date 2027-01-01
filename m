From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workout-tracker: 3.1.0 -> 3.1.1
Date: Fri, 01 Jan 2027 02:06:18 +0000
Message-ID: <610024.patch.bf813bd39456@nixpkgs.nixlore.dev>
In-Reply-To: <610024@nixpkgs.nixlore.dev>
References: <610024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610024/commits/bf813bd39456781cb6018c954d6585488a500b24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workout-tracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index e39442772905..d3c5e1a76a09 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -8,19 +8,19 @@
 }:
 let
   pname = "workout-tracker";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "workout-tracker";
     tag = "v${version}";
-    hash = "sha256-PK584NzoyqacMPs2lFvcSuPzH064EeUE3GsALOKiI7c=";
+    hash = "sha256-W9oCBECUYYxYnmqGRnL8S6hxrc+t38bltIo3Pk6XaVI=";
   };
 
   assets = buildNpmPackage {
     pname = "${pname}-assets";
     inherit version src;
-    npmDepsHash = "sha256-XA8NQx5seRfMBCFZfr+7kP2HNNkU0uy4MtmzGsedTKo=";
+    npmDepsHash = "sha256-PllV19TPHFM2Vo5H7C+ASQMClStOFCM6NOv2paDezww=";
     makeCacheWritable = true;
     postPatch = ''
       cd frontend
