From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.cap32: 0-unstable-2026-10-30 -> 0-unstable-2026-12-09
Date: Thu, 17 Dec 2026 01:36:07 +0000
Message-ID: <603474.patch.aa6293c7593b@nixpkgs.nixlore.dev>
In-Reply-To: <603474@nixpkgs.nixlore.dev>
References: <603474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603474/commits/aa6293c7593bba42e2fefa0b9604b88c36d2a7ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/cap32.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/cap32.nix b/pkgs/by-name/li/libretroPackages/cores/cap32.nix
index cdd551bfcc51..0138abe10182 100644
--- a/pkgs/by-name/li/libretroPackages/cores/cap32.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/cap32.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "cap32";
-  version = "0-unstable-2026-10-30";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-cap32";
-    rev = "06ad0da5d003ab8f2359300ebce4cf31d4c55b6e";
-    hash = "sha256-nw7DOXs0Jkm/vNNYmQ3UoqguiQVkxg+Qp8HT/uDHXnA=";
+    rev = "53ad3c3757fb8a7db1e77188248414be21ae20a0";
+    hash = "sha256-FkYQ1QkeArYE6vkNQd5CO9a4pBEPMYBmg8dE/wnl3OE=";
   };
 
   makefile = "Makefile";
