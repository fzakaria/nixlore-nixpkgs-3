From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libretro.parallel-n64: 0-unstable-2026-12-22 -> 0-unstable-2026-12-23
Date: Mon, 28 Dec 2026 02:52:58 +0000
Message-ID: <608313.patch.e0905a7da57e@nixpkgs.nixlore.dev>
In-Reply-To: <608313@nixpkgs.nixlore.dev>
References: <608313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608313/commits/e0905a7da57e579203f110c4b63519bd50dc8d24
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index 79cb565df51f..2a6bc7f674d1 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2026-12-22";
+  version = "0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "ebb4555689f270f952c6397debb3f02fb2fe6c88";
-    hash = "sha256-zAt/LTdSF6kuNoOcEphYKxeAxGPqzR/oHBLjcJp8I5o=";
+    rev = "ab94e96d1ace3648ffaa4a866ac106ea249404dd";
+    hash = "sha256-B8WGM36PkEVww2gbUjd8Yuor5B7s7o4n6oOzSgUQrvA=";
   };
 
   extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
