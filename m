From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahoy: 3.0.2 -> 3.1.0
Date: Fri, 18 Dec 2026 08:59:08 +0000
Message-ID: <604109.patch.5b08d26b4b37@nixpkgs.nixlore.dev>
In-Reply-To: <604109@nixpkgs.nixlore.dev>
References: <604109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604109/commits/5b08d26b4b37b5a8248127cb0bbfb6fd7118f656
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ahoy-cli/ahoy/compare/v3.0.2...v3.1.0

Changelog: https://github.com/ahoy-cli/ahoy/releases/tag/v3.1.0
---
 pkgs/by-name/ah/ahoy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index 4ec991e0d387..0df48c731e29 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ahoy";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "ahoy-cli";
     repo = "ahoy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NYnD+lSRAPrLUdY28L3YMUIy9jZFhGbsP3S60KH31Y4=";
+    hash = "sha256-WvaS+UFx2kP47FKTkRZH27ls5ZnN9i5tK73Ty+kYKW8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/v2";
