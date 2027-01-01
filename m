From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae2021: 0-unstable-2026-12-14 -> 0-unstable-2026-12-29
Date: Fri, 01 Jan 2027 23:51:14 +0000
Message-ID: <610362.patch.ce1e42ecb4ae@nixpkgs.nixlore.dev>
In-Reply-To: <610362@nixpkgs.nixlore.dev>
References: <610362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610362/commits/ce1e42ecb4ae8fe4153262eb1832fd45b5c55e75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae2021.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
index 03a21a9299e8..831611b6a8c7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae2021.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "puae2021";
-  version = "0-unstable-2026-12-14";
+  version = "0-unstable-2026-12-29";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "7cb57adb4b83f7d00c02c34f84a400afd4d0613e";
-    hash = "sha256-OY/6bIojdscnOZiFtdROlhssVRfu9qrP6XMkAu7BZ9M=";
+    rev = "7a985e9314a97a27b300c87f5b609ccca14a8785";
+    hash = "sha256-/edIkhMdFYb74f0aYgszs4S6XhTmq9xoPB/82TP1j90=";
   };
 
   makefile = "Makefile";
