From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-12-09 -> sdk-v0.0.5-unstable-2026-12-20
Date: Sun, 20 Dec 2026 07:23:36 +0000
Message-ID: <604960.patch.daf5916db746@nixpkgs.nixlore.dev>
In-Reply-To: <604960@nixpkgs.nixlore.dev>
References: <604960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604960/commits/daf5916db7465c110469f6feff11d6006a981fd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index f14c1bbf665b..94f3ee6c6dc6 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-12-09";
+  version = "sdk-v0.0.5-unstable-2026-12-20";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "07f5eb44f95d468ba004f6250a4ae7e4e316a63c";
-    hash = "sha256-XTNJc6rTHAVl4NJQ+JgFwVKlDqZCkjQvUiF/oqOueqI=";
+    rev = "a95f457a5f5f3a88b0ad125d4e6d45abf9c8f79b";
+    hash = "sha256-kfjKgtc9aEVpNm9HNvklm8tSFAKb3cOM9UoolJ+MISg=";
   };
 
   node_modules = node_modules finalAttrs;
