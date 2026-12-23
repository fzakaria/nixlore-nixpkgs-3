From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ffmpeg_7: 7.1.5 -> 7.1.6
Date: Wed, 23 Dec 2026 20:29:43 +0000
Message-ID: <606622.patch.c1e171579bf6@nixpkgs.nixlore.dev>
In-Reply-To: <606622@nixpkgs.nixlore.dev>
References: <606622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606622/commits/c1e171579bf6f33b84ce39d679292287dd30b146
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 443675c988148f6c6295b912b44babada1c2c20a)
---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 21a13e9af3a4..d6dcddd9b12e 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -26,8 +26,8 @@ let
   };
 
   v7 = {
-    version = "7.1.5";
-    hash = "sha256-DjmW5LeI9OJmPeIh61znAns4+kolxwKguEvKawgxy8I=";
+    version = "7.1.6";
+    hash = "sha256-z/U/7uI3uilwSWoEA6TuyFhEv2HzjyY5WUYSQ0FhxV4=";
   };
 
   v8 = {
