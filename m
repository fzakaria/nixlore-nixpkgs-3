From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code: 0.29.6 -> 0.30.6
Date: Sat, 19 Dec 2026 00:55:09 +0000
Message-ID: <604464.patch.d414e8400551@nixpkgs.nixlore.dev>
In-Reply-To: <604464@nixpkgs.nixlore.dev>
References: <604464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604464/commits/d414e840055144aa578c092c9d13e8ee817d69e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index 4db7d7fe322a..11b5ef136ed2 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -70,13 +70,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "qwen-code";
-  version = "0.29.6";
+  version = "0.30.6";
 
   src = fetchFromGitHub {
     owner = "QwenLM";
     repo = "qwen-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q9Zh/Er3XV9JHqKfe23z2f0RgDvOlS5zrYbV6E9ajRk=";
+    hash = "sha256-Sy6FcvCmE+4n/r3EpqNvlLuMyjt52w/8Z3EVS9jKQWU=";
   };
 
   npmDeps = null;
@@ -88,7 +88,7 @@ buildNpmPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-N41kGoEZ/q/NeOBZzql7EsCUmMrW0LSlG7i4HQH2FUA=";
+    hash = "sha256-htHT+sSLayU/Qj7BJJM6+Mq0X9wS1cfGg/r3aBrrbso=";
   };
   npmConfigHook = pnpmConfigHook;
   dontNpmPrune = true;
