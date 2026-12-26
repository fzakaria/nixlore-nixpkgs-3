From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.genesis-plus-gx: 0-unstable-2026-11-25 -> 0-unstable-2026-12-25
Date: Sat, 26 Dec 2026 06:13:14 +0000
Message-ID: <607531.patch.556fa9cc2319@nixpkgs.nixlore.dev>
In-Reply-To: <607531@nixpkgs.nixlore.dev>
References: <607531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607531/commits/556fa9cc23198a466476316c0ede9993a3eb8dab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
index a19e156a1f33..1c5be145eb91 100644
--- a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "Genesis-Plus-GX";
-    rev = "51348f65738b0c75f4b8b4488fbc67645e3769af";
-    hash = "sha256-dDkUm2SJv30MVd2KXcSL0Bj0bf0x/DrwG7JkrOF7hLk=";
+    rev = "5d0164bc3f6795c84bc1f0035554743d14604acc";
+    hash = "sha256-Mqb0HMoriXxLbtLBMOzedNYk2wPXRH/CWqNpNQzgtYI=";
   };
 
   meta = {
