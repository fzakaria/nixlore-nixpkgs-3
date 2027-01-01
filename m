From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] cosh: 0.4.2 -> 0.4.3
Date: Fri, 01 Jan 2027 09:52:09 +0000
Message-ID: <610097.patch.c22815bfb35c@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/c22815bfb35c6cfb2234e543d61780ee5341a57d
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a959dd6899e8eee1f48dde7f435e3eeee04c0e9)
---
 pkgs/by-name/co/cosh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index 105137693750..04a9d1fe0222 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosh";
-  version = "0.4.2";
+  version = "0.4.3";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tomhrr";
     repo = "cosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IGLLOBT+UxdB4PUVvnGGvLu4zh+rUdq6jdIQk+wFiQ4=";
+    hash = "sha256-SzHCs7u/SJeydM3v7wimR+FN9e3JUedpsgpG+GiGiO0=";
   };
 
-  cargoHash = "sha256-UeqgD7gQXllkIUXKTVtXi/NTBhRNNkHSesFECR+vbrs=";
+  cargoHash = "sha256-iKMqLkGTkn2Lfrr0jph1m36Wxn+C2impGU6MQh7LIFs=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
