From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/81] wakapi: 2.19.1 -> 2.20.0
Date: Sat, 26 Dec 2026 17:02:30 +0000
Message-ID: <607698.patch.b0799505beec@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/b0799505beeca49fcfaf2f6873b1f149ebfe7e90
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wakapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index 04a60c33ceb4..4e0e009d61c1 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.19.1";
+  version = "2.20.0";
 in
 buildGoLatestModule {
   pname = "wakapi";
@@ -16,10 +16,10 @@ buildGoLatestModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-An2s/bwpfI7CEahkfpc3bOq+AxDICeaNOxJyc5vj1k0=";
+    hash = "sha256-RoczuWGkUXYcAW0xk6TEDl50VGEGYF1Sea1ckELMEVs=";
   };
 
-  vendorHash = "sha256-/jOe6MqV8dUMqIUV87xuICYvx3ZzCj+OL1eVWIif1Zg=";
+  vendorHash = "sha256-AvRJFNH8E57p5JNMguU5sj8rBzTn3aRuQMoFjajux3E=";
 
   # Not a go module required by the project, contains development utilities
   excludedPackages = [ "scripts" ];
