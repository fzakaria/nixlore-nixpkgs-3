From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x: 0-unstable-2026-12-07 -> 0-unstable-2026-12-13
Date: Sat, 19 Dec 2026 12:55:55 +0000
Message-ID: <604637.patch.d9ba1e8212a2@nixpkgs.nixlore.dev>
In-Reply-To: <604637@nixpkgs.nixlore.dev>
References: <604637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604637/commits/d9ba1e8212a27880fed070d6e913cc6d2ce39e98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
index 45e474ab9c23..a72c83e7ff8f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2026-12-07";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "3144537a2355fb85c26b94142dedc0754bbb8e7c";
-    hash = "sha256-e+Ej0PWETWt76Haz2TDwSdX9ScoK69MiIxjukQ/SBfA=";
+    rev = "e466fef5b122825090097eb78370638d554fd492";
+    hash = "sha256-cFctdZ/ZfluW0ToYjh/U55CqwtMh5CgGorKqPXAzTvw=";
   };
 
   makefile = "Makefile";
