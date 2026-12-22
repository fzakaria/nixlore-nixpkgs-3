From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-12-11 -> 3.7.0-unstable-2026-12-14
Date: Tue, 22 Dec 2026 10:26:17 +0000
Message-ID: <605940.patch.98eea86d0cd5@nixpkgs.nixlore.dev>
In-Reply-To: <605940@nixpkgs.nixlore.dev>
References: <605940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605940/commits/98eea86d0cd5358ca08caf817517c39fd3b1b912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 78d98797ea7c..86d5087dd407 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-12-11";
+  version = "3.7.0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "a6c7a5efe3c430ea8380f3f26107d2e6caa8e3fe";
-    hash = "sha256-WkRPt3crps9L631XNn6bNPQ738jFCf9XtDdrUDwPFWY=";
+    rev = "4387e44628a06ea5a04cfa88e50de4cffedfb886";
+    hash = "sha256-Pr9C+YkzRyso7S5YxMEqMsXUHesXhINnwOM8gVNlEfY=";
   };
 
   patches = [
