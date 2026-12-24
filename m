From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.44.51 -> 2.45.0
Date: Thu, 24 Dec 2026 05:42:52 +0000
Message-ID: <606787.patch.3f19a2cbed67@nixpkgs.nixlore.dev>
In-Reply-To: <606787@nixpkgs.nixlore.dev>
References: <606787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606787/commits/3f19a2cbed67f99594f7a2bc7379ca9d7debd0e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d64ce28da67f96ab0f8fb7fa88b16645c01f7df)
---
 pkgs/by-name/su/sub-store/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index a805eee38d96..9668fe58f185 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.44.51";
+  version = "2.45.0";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-P+H2FQrGz0qmLMP2q8Go7TyvLZW/oqiK+fnXy8eK+GY=";
+    hash = "sha256-XTYVYf8hxbPwlZsJ8wkKqa3JPk0j4iyUM9w9SRDfP3I=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
