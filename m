From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] libretro.genesis-plus-gx: 0-unstable-2026-11-25 -> 0-unstable-2026-12-25
Date: Fri, 18 Dec 2026 23:02:40 +0000
Message-ID: <604439.patch.675233677c26@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/675233677c26fba9f8b2d3ce91dd0ed5fa52541f
X-GitHub-Login: Merded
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
