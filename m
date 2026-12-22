From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2026-12-10 -> 0-unstable-2026-12-22
Date: Tue, 22 Dec 2026 11:52:47 +0000
Message-ID: <605962.patch.7d0376338877@nixpkgs.nixlore.dev>
In-Reply-To: <605962@nixpkgs.nixlore.dev>
References: <605962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605962/commits/7d037633887757e0a5a3758d44d654994be8893d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index 7d266cf1bdc4..79cb565df51f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "df52ac47ba39cc9708ce493cd046950d8a51c886";
-    hash = "sha256-Z/2hsD1NbUihPWCdfRbrKp4n2Karuppkviz8fvsu8cY=";
+    rev = "ebb4555689f270f952c6397debb3f02fb2fe6c88";
+    hash = "sha256-zAt/LTdSF6kuNoOcEphYKxeAxGPqzR/oHBLjcJp8I5o=";
   };
 
   extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
