From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearsystem: 3.9.27 -> 3.9.28
Date: Wed, 30 Dec 2026 15:49:14 +0000
Message-ID: <609480.patch.ac768265b1a7@nixpkgs.nixlore.dev>
In-Reply-To: <609480@nixpkgs.nixlore.dev>
References: <609480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609480/commits/ac768265b1a749e1dd7b58e092b9cb82b7460b10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearsystem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
index 174bc75d9c45..191dcae9b117 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
@@ -7,13 +7,13 @@
 
 mkLibretroCore (finalAttrs: {
   core = "gearsystem";
-  version = "3.9.27";
+  version = "3.9.28";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "gearsystem";
     tag = finalAttrs.version;
-    hash = "sha256-gLlp75fJcJ5MO+VNDWze2uPTLydMmb6FgB90Ow6CMeM=";
+    hash = "sha256-VIOFtK6+UN070urnJ09+s1mcWyYviwf855h33ZB/NmY=";
   };
 
   sourceRoot = "source/platforms/libretro";
