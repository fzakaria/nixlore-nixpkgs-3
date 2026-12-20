From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae2021: 0-unstable-2026-12-02 -> 0-unstable-2026-12-14
Date: Sun, 20 Dec 2026 11:38:51 +0000
Message-ID: <605038.patch.0ae343c80007@nixpkgs.nixlore.dev>
In-Reply-To: <605038@nixpkgs.nixlore.dev>
References: <605038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605038/commits/0ae343c800071627e45b7867599f84f54ddd3757
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae2021.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
index c2bf65def0ac..8015694a0a09 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "puae2021";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "80a612b323d55d68fac818a5e147606585ea942a";
-    hash = "sha256-0GfZ7ZRJWALLwp1GrvGXPGroxAcEqquQbtL7FdndAAg=";
+    rev = "7cb57adb4b83f7d00c02c34f84a400afd4d0613e";
+    hash = "sha256-OY/6bIojdscnOZiFtdROlhssVRfu9qrP6XMkAu7BZ9M=";
   };
 
   makefile = "Makefile";
