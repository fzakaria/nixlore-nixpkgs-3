From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-12-19 -> 0-unstable-2026-12-31
Date: Fri, 01 Jan 2027 04:06:19 +0000
Message-ID: <610043.patch.e882971011f6@nixpkgs.nixlore.dev>
In-Reply-To: <610043@nixpkgs.nixlore.dev>
References: <610043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610043/commits/e882971011f69b536f35eb2160070217918f90a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index ed5f89f5a99c..8e4950b895fe 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-12-19";
+  version = "0-unstable-2026-12-31";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "64e84f89105bc86486ad4cab4039222b254e776d";
-    hash = "sha256-CgWC+rcOLcgqJ1ru0PkYoawyf+8/sJfmTEqSrRAWbSE=";
+    rev = "564f3344f47b258c16567201e007b9b7bf9764e0";
+    hash = "sha256-2E4hmGbdbgMclFpCW8kVWqqprsYa+0JfK0QsZ6SIovs=";
   };
 
   # Use the target of nixpkgs
