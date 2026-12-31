From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2026-12-13 -> 0-unstable-2026-12-26
Date: Thu, 31 Dec 2026 00:08:39 +0000
Message-ID: <609629.patch.bc899bc4b881@nixpkgs.nixlore.dev>
In-Reply-To: <609629@nixpkgs.nixlore.dev>
References: <609629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609629/commits/bc899bc4b881b5b9cb9fc9a2a86f2cac2f9414c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
index 3c62d1ef1813..6732d3905df6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2026-12-13";
+  version = "0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "d071ee07c39b5501bb7de5122beae05e11649fc6";
-    hash = "sha256-BouH1W1xthYsVZunM+D9ME5U1p6nrAs6GqamG1I0x7o=";
+    rev = "f7f5868259ded630f4d6a6cb5837d11425b37864";
+    hash = "sha256-QClpsOUxKG4tPOacjEAxFWfOblQKfPEyv/ydWtYA7ws=";
   };
 
   makefile = "Makefile";
