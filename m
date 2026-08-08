From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/45] libretro.nestopia: 0-unstable-2026-12-13 -> 0-unstable-2026-12-26
Date: Sat, 08 Aug 2026 19:58:42 +0000
Message-ID: <550583.patch.beaff206abba@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/beaff206abbaced23ee22a5cedf62b685584ff30
X-GitHub-Login: ninelore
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
