From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.o2em: 0-unstable-2026-07-21 -> 0-unstable-2026-12-13
Date: Mon, 14 Dec 2026 13:17:19 +0000
Message-ID: <602317.patch.2001df4d2aa6@nixpkgs.nixlore.dev>
In-Reply-To: <602317@nixpkgs.nixlore.dev>
References: <602317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602317/commits/2001df4d2aa659d077611135ea795529c922f3b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214131719.FJSaNCnBGD5dQnphRnuJ9N6QE8_O7bdEvX031-y1w-M@z>

---
 pkgs/by-name/li/libretroPackages/cores/o2em.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/o2em.nix b/pkgs/by-name/li/libretroPackages/cores/o2em.nix
index 69a97ed4021e..1014c5a46dde 100644
--- a/pkgs/by-name/li/libretroPackages/cores/o2em.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/o2em.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "o2em";
-  version = "0-unstable-2026-07-21";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-o2em";
-    rev = "679d6fec04963f6e70a7ec217e3d0ebb1fe472fc";
-    hash = "sha256-s09Enxt3ziiAITNWk6FVgOblE2T2t1UjyI2TFbl3LtQ=";
+    rev = "14629e951febf3ff15d3ecb47cc8b4d010e8f535";
+    hash = "sha256-rAnKA55DVyfb5jsuctCCZdFVeCVBpka7O7Bt0Sln8DE=";
   };
 
   makefile = "Makefile";
