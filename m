From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 3.15.0 -> 3.16.0
Date: Tue, 22 Dec 2026 07:59:48 +0000
Message-ID: <605898.patch.f554e9fa90db@nixpkgs.nixlore.dev>
In-Reply-To: <605898@nixpkgs.nixlore.dev>
References: <605898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605898/commits/f554e9fa90dbb94f676053c1b4eaa0c6a668292a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
index 405c6dc69b26..49d3aeb72f69 100644
--- a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore (finalAttrs: {
   core = "virtualjaguar";
-  version = "3.15.0";
+  version = "3.16.0";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-750pqv93fecurroiq/k5gVDzUowifnYSugDV2SXhSH4=";
+    hash = "sha256-NAeJ1N9Z/xPsvrzK3NXzyA3SIYi4V6m7t22Rc5S7IIg=";
   };
 
   postPatch = ''
