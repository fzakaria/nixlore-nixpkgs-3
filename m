From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.44.37 -> 2.44.51
Date: Mon, 21 Dec 2026 23:40:47 +0000
Message-ID: <605769.patch.6667f987e58a@nixpkgs.nixlore.dev>
In-Reply-To: <605769@nixpkgs.nixlore.dev>
References: <605769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605769/commits/6667f987e58a662d157ce351c879fe777c7eb1c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4cc4d3e7c8bad42775fa63b43e1befd2829b0dc)
---
 pkgs/by-name/su/sub-store/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index 1fc1a08b7f63..a805eee38d96 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.44.37";
+  version = "2.44.51";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-A917WORSAETD3uHtwGJ8OV1r8jSdKqfJpge8jOJtTtQ=";
+    hash = "sha256-P+H2FQrGz0qmLMP2q8Go7TyvLZW/oqiK+fnXy8eK+GY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
@@ -49,7 +49,7 @@ buildNpmPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-CmAmZycO/ObCChi3vUOK+WofPrzgPOQfyuhsHmK9lNg=";
+    hash = "sha256-oGSuTF2mVg9Cy3wvwYMENlrCdmWzJzvhPgOe9RiQWps=";
   };
 
   npmConfigHook = pnpmConfigHook;
