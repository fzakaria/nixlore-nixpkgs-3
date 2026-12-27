From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro.melonds: 0-unstable-2026-11-15 -> 0-unstable-2026-12-24
Date: Sun, 27 Dec 2026 21:15:50 +0000
Message-ID: <608225.patch.c28279850532@nixpkgs.nixlore.dev>
In-Reply-To: <608225@nixpkgs.nixlore.dev>
References: <608225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608225/commits/c282798505329becce109909095d652526f9ee76
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/melonds.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/melonds.nix b/pkgs/by-name/li/libretroPackages/cores/melonds.nix
index 0bf97c4c926a..f37ca63cffe2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/melonds.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/melonds.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "melonds";
-  version = "0-unstable-2026-11-15";
+  version = "0-unstable-2026-12-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "melonds";
-    rev = "4081e8358e66f1ea11879560be6b813dfeaab75a";
-    hash = "sha256-vFupodrFooyB0BKPOF3rt9fYCiARt9PJtojVRNb4GdQ=";
+    rev = "77c89bc0bb0e3e01f84336324c55962493ecbe36";
+    hash = "sha256-KrkQAjPtWghJLJnrr7UFDf6D7ZHSOs/1N/veTOaL+yk=";
   };
 
   extraBuildInputs = [
