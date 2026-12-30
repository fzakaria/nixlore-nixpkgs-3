From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nest-cli: 12.0.15 -> 12.1.0
Date: Wed, 30 Dec 2026 09:53:33 +0000
Message-ID: <609370.patch.feeb55ab602e@nixpkgs.nixlore.dev>
In-Reply-To: <609370@nixpkgs.nixlore.dev>
References: <609370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609370/commits/feeb55ab602e865f4bd543eeb7a0bc8653238cce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0130660530d8159ce85333d7a725791494e3c4ea)
---
 pkgs/by-name/ne/nest-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nest-cli/package.nix b/pkgs/by-name/ne/nest-cli/package.nix
index 64ab45832f74..c7e83a3e489b 100644
--- a/pkgs/by-name/ne/nest-cli/package.nix
+++ b/pkgs/by-name/ne/nest-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nest-cli";
-  version = "12.0.15";
+  version = "12.1.0";
 
   src = fetchFromGitHub {
     owner = "nestjs";
     repo = "nest-cli";
     tag = finalAttrs.version;
-    hash = "sha256-y8cC8ytRUCXHWa0f2aQShtSG63IVome2i3H2ZmwXzKQ=";
+    hash = "sha256-9y+OXC8aQEhlTO1Zyr2qkZ0YoYkT92f+3m3c+EuNz+s=";
   };
 
-  npmDepsHash = "sha256-8t4eoJ1HEOCMO2/cYsbz0f1mKGOtvYfhfE/hp9OVrzw=";
+  npmDepsHash = "sha256-g3Jy9wM5EBzUqW6SCPq4XmGkScxnoZsYxPr8Nnd11/U=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   env = {
