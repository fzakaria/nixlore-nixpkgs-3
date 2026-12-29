From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prboom: 0-unstable-2026-11-22 -> 0-unstable-2026-12-29
Date: Tue, 29 Dec 2026 16:29:25 +0000
Message-ID: <609001.patch.3129723e7211@nixpkgs.nixlore.dev>
In-Reply-To: <609001@nixpkgs.nixlore.dev>
References: <609001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609001/commits/3129723e7211a5eefb8c33dd33f6404181e7e283
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/prboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/prboom.nix b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
index c555cd9510b7..137aab07fd9e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/prboom.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "0-unstable-2026-11-22";
+  version = "0-unstable-2026-12-29";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-prboom";
-    rev = "ab781e69a8bdb1e8b086df960b09a786f69850f1";
-    hash = "sha256-z4q/NUj05sTkq/YePL3kPhuFovkouVRDx/D+RAKmJf8=";
+    rev = "574b2352f83cd9158719c5ce8e0baac2304c6990";
+    hash = "sha256-k8NhUvzlomsHi5PBnNZEeKKW+ZsWikQvpWd7qy9mcNs=";
   };
 
   makefile = "Makefile";
