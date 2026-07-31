From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-11-09 -> 0-unstable-2026-12-15
Date: Fri, 31 Jul 2026 22:23:02 +0000
Message-ID: <547913.patch.f52f53b8c993@nixpkgs.nixlore.dev>
In-Reply-To: <547913@nixpkgs.nixlore.dev>
References: <547913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547913/commits/f52f53b8c993ba4e4a668583fb8c06046401a799
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 0ed75a9da222..1ebad917bd66 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "02b9c9469069fa0c4f92acccb093a1c880532faf";
-    hash = "sha256-fxb+NOuqKQ2/asrrrGnxXCDo9rl8tizZoqzjDE6ios8=";
+    rev = "60696a7d9f92189e3bd60bad3a01f031499c30b7";
+    hash = "sha256-u5Z5wN7yGl7JT5b5Gg7Q15U+YgovsI2vYEBVG6PINuU=";
   };
 
-  cargoHash = "sha256-yUO4bPRMqyq7EQ6WGCEx/XPxVIpbxOdinS8RjGIjAdg=";
+  cargoHash = "sha256-lvTpxaijkHuy5yeqRTjCQhZqWRozNBc0776zChJJBmY=";
 
   cargoBuildFlags = [ "--workspace" ];
 
