From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badness: 0.30.0 -> 1.0.0
Date: Mon, 14 Dec 2026 19:53:30 +0000
Message-ID: <602451.patch.44912c1ecea8@nixpkgs.nixlore.dev>
In-Reply-To: <602451@nixpkgs.nixlore.dev>
References: <602451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602451/commits/44912c1ecea8d5141c86bf77204a3d59cd31be0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badness/package.nix b/pkgs/by-name/ba/badness/package.nix
index eadc4c6c22a8..47abdc1eb8ad 100644
--- a/pkgs/by-name/ba/badness/package.nix
+++ b/pkgs/by-name/ba/badness/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "badness";
-  version = "0.30.0";
+  version = "1.0.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "badness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SglC9LsKUBx04D3OO33s095PH/u9b27gtZwGZDTG9RA=";
+    hash = "sha256-gN6Ff/GOBLjT0Ms2WZ2irdFfxYZLeQ3u9FDBF8nlaw4=";
   };
 
-  cargoHash = "sha256-8N1q0sDCwZHOZEsP6m46h4HRYJs4OrQClARJwG4POqU=";
+  cargoHash = "sha256-0qxhE/cLjm3KYwtYIxgR5CcG0qeeUnLVnag2lLuKVXQ=";
 
   nativeBuildInputs = [
     installShellFiles
