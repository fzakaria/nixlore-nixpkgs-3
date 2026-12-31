From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] libretro.theodore: 0-unstable-2026-12-18 -> 0-unstable-2026-12-29
Date: Thu, 31 Dec 2026 19:50:26 +0000
Message-ID: <609932.patch.ed6ca9f8e0b4@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/ed6ca9f8e0b45a070285846ec203b474ccae11d3
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/theodore.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/theodore.nix b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
index cfc0cc32d4a1..76acae0821b8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/theodore.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "theodore";
-  version = "0-unstable-2026-12-18";
+  version = "0-unstable-2026-12-29";
 
   src = fetchFromGitHub {
     owner = "Zlika";
     repo = "theodore";
-    rev = "5d3cf97e91efd7c3ce0e297d187d65a4a7bac106";
-    hash = "sha256-EA9MmHORk2HfuwxjjavF50i2CnJDuKFubeFkmhuA+6o=";
+    rev = "68206f580cf64ae22c271f0aed76b79d009b6473";
+    hash = "sha256-3UXNOtXz9dQO1McdaIGJJd9xdPVXJ+2Il9NEdx5FwRc=";
     fetchSubmodules = true;
   };
 
