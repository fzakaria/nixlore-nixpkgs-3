From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm-sdl-cpp: 0-unstable-2026-01-20 -> 2.0.0-pre1-unstable-2026-12-15
Date: Sat, 11 Apr 2026 13:50:24 +0000
Message-ID: <508974.patch.d7a2a1b9a56d@nixpkgs.nixlore.dev>
In-Reply-To: <508974@nixpkgs.nixlore.dev>
References: <508974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508974/commits/d7a2a1b9a56d2ef072fdf786d8f309e27874fb8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
index 54cfc3a09066..54556b05d911 100644
--- a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "projectm-sdl-cpp";
-  version = "0-unstable-2026-01-20";
+  version = "2.0.0-pre1-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "frontend-sdl-cpp";
-    rev = "7a07229428c51378f43843cf160bcddc21ef70ff";
-    hash = "sha256-hz1Au5Gn10Yi5f7d7UiQOHTCU00Ze5UoQ40jirg54Pc=";
+    rev = "90f8fb0456c2c42c2424e43cade2c19173a802f4";
+    hash = "sha256-xKMD1/reWna6Txs+DmgCDshwmTXud8FKcqUp2q4V8x8=";
     fetchSubmodules = true;
   };
 
