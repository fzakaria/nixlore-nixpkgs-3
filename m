From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opengist: 1.15.3 -> 1.16.0
Date: Fri, 18 Dec 2026 06:37:05 +0000
Message-ID: <604077.patch.a36ac1bff2d9@nixpkgs.nixlore.dev>
In-Reply-To: <604077@nixpkgs.nixlore.dev>
References: <604077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604077/commits/a36ac1bff2d924abbb71c44ff285ae9717599493
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: on master the commit contains unnecessary package-lock.json update
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/op/opengist/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index bb393e28de7e..ca16e4128544 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -12,13 +12,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "opengist";
-  version = "1.15.3";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "thomiceli";
     repo = "opengist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tDmWv3Tsfgskn94RGrREBLyOJir2+OuCo7M7qXSOcZ8=";
+    hash = "sha256-8wztvUJlQapkwgY43bAYHvRmLg0dLqhJmNdvWlx/fIA=";
   };
 
   frontend = buildNpmPackage {
@@ -35,10 +35,10 @@ buildGo127Module (finalAttrs: {
       cp -R public $out
     '';
 
-    npmDepsHash = "sha256-9MqW3K2LxNXbB/+A8N8kDkBW5+KZHisOtfqJHqcJ4dQ=";
+    npmDepsHash = "sha256-C4m5/vaig/aMyX/cN3EOSnLsOzYouJt+WJoScFnnUF4=";
   };
 
-  vendorHash = "sha256-7YbKUeV+Lm7D/5jIqVm71EnRL4FDFops9c8zTXQMS1Y=";
+  vendorHash = "sha256-sC8oTwNQN6fOqYTfd6XZX10MAOfxdQlDOu5UKlQq4ms=";
 
   tags = [ "fs_embed" ];
 
