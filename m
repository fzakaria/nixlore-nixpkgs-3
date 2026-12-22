From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gpsp: 0-unstable-2026-09-19 -> 0-unstable-2026-12-14
Date: Tue, 22 Dec 2026 02:47:16 +0000
Message-ID: <605826.patch.90200aadf05d@nixpkgs.nixlore.dev>
In-Reply-To: <605826@nixpkgs.nixlore.dev>
References: <605826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605826/commits/90200aadf05ddc9e0bc899bca88d1e9b4fc2178c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gpsp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gpsp.nix b/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
index fe4c57a1f933..6288583261f7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gpsp";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gpsp";
-    rev = "5819380c2ffb0900219d700a382ee68c464ebb99";
-    hash = "sha256-WAvYHs4YlGm5pTwFdbuZihewCnUlsrbABqV+9YnRNi8=";
+    rev = "6d362f608b1ea758062c8a0720f921946229ecf6";
+    hash = "sha256-BdnhnnezmosL8wAwxHQ+7S946z0401oM9phxaIWPe08=";
   };
 
   makefile = "Makefile";
