From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code: 0.30.6 -> 0.35.1
Date: Thu, 31 Dec 2026 06:34:39 +0000
Message-ID: <609718.patch.49d96c84a9fe@nixpkgs.nixlore.dev>
In-Reply-To: <609718@nixpkgs.nixlore.dev>
References: <609718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609718/commits/49d96c84a9fe8799e7c2d888a37b28d6586d1816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index 11b5ef136ed2..86e5650cdf28 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -70,13 +70,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "qwen-code";
-  version = "0.30.6";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "QwenLM";
     repo = "qwen-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sy6FcvCmE+4n/r3EpqNvlLuMyjt52w/8Z3EVS9jKQWU=";
+    hash = "sha256-iG+36mNeK6pHl+HDYgKIntijrC+eKLEhQVhDUL5Xra4=";
   };
 
   npmDeps = null;
@@ -88,7 +88,7 @@ buildNpmPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-htHT+sSLayU/Qj7BJJM6+Mq0X9wS1cfGg/r3aBrrbso=";
+    hash = "sha256-nUxfRThU8S+ksf/9digVzgP5AgLUG4gUgVHTKIBP4io=";
   };
   npmConfigHook = pnpmConfigHook;
   dontNpmPrune = true;
