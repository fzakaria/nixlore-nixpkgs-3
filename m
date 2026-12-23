From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ffmpeg_4: 4.4.8 -> 4.4.9
Date: Wed, 23 Dec 2026 20:29:41 +0000
Message-ID: <606622.patch.a11af524f51e@nixpkgs.nixlore.dev>
In-Reply-To: <606622@nixpkgs.nixlore.dev>
References: <606622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606622/commits/a11af524f51ec1729276b7fdf091fcb6c9c70585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7099399535624c8d4ac444405f68f25cb15334ed)
---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index ad151438d795..16f407f4b999 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -16,8 +16,8 @@ let
     );
 
   v4 = {
-    version = "4.4.8";
-    hash = "sha256-byCiCiuwrikID6hCe0CD2KyPVUYuGmas5Zs0fd6dJRQ=";
+    version = "4.4.9";
+    hash = "sha256-wFd4T7ZShEen6qC+ncGDMXtb62XJV+GlTxriT8Y/nmQ=";
   };
 
   v6 = {
