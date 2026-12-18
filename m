From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.yabause: 0-unstable-2026-05-30 -> 0-unstable-2026-12-13
Date: Fri, 18 Dec 2026 11:28:19 +0000
Message-ID: <604171.patch.7f98e8e84af6@nixpkgs.nixlore.dev>
In-Reply-To: <604171@nixpkgs.nixlore.dev>
References: <604171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604171/commits/7f98e8e84af6f85f3b5350327823fc9e72a3656a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/yabause.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/yabause.nix b/pkgs/by-name/li/libretroPackages/cores/yabause.nix
index df0e6ae2a15e..5bf486c38ec0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/yabause.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/yabause.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "yabause";
-  version = "0-unstable-2026-05-30";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "yabause";
-    rev = "8926b0c6c347f8c5c755911ddb0ac695420ffbf8";
-    hash = "sha256-6MTUq1p3PWNwPqFmLu21BVOrHBl1koEQ98d9+B8qYq8=";
+    rev = "80f30ebb54f5799b5eab577cef4fffb94c9f5ece";
+    hash = "sha256-4icu90kh23O2RpeY3+KC0b0nYx+doD+fv4qP1hLsa58=";
   };
 
   makefile = "Makefile";
