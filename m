From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox: 0-unstable-2026-12-19 -> 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 10:44:57 +0000
Message-ID: <608873.patch.713fe3c9af86@nixpkgs.nixlore.dev>
In-Reply-To: <608873@nixpkgs.nixlore.dev>
References: <608873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608873/commits/713fe3c9af86ef68509b0ae14b09db9392b971af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229104457.ua1JR80PV32o-5l2_LHTYOAalZg7-UWJgOk4U4Z4P6Q@z>

---
 pkgs/by-name/li/libretroPackages/cores/dosbox.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
index a8f688505c5b..edb859de1f77 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore (finalAttrs: {
   core = "dosbox";
-  version = "0-unstable-2026-12-19";
+  version = "0-unstable-2026-12-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dosbox-libretro";
-    rev = "becf28bd945b18b588a9995bf7e4bcfd814050a9";
-    hash = "sha256-a23cV8qIc+LweluJsNyL9QdPRVPhlofR0MAYgN94acc=";
+    rev = "db95393f0e98d3dfa49f2d23eba55eec80c57e99";
+    hash = "sha256-G/6SxUQh5yqRSbYFsbxD7LjAa/5fdQqEfA7UjJwJU7U=";
     fetchSubmodules = true;
     # The Windows headers have names that only differ in case, which changes
     # the hash on case-insensitive filesystems
