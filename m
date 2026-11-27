From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipekit: 8.6.1 -> 9.1.1
Date: Fri, 27 Nov 2026 14:14:01 +0000
Message-ID: <594192.patch.10f4e39e3a54@nixpkgs.nixlore.dev>
In-Reply-To: <594192@nixpkgs.nixlore.dev>
References: <594192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594192/commits/10f4e39e3a546b43b34739f8280b9d4fd57dd655
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipekit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipekit/package.nix b/pkgs/by-name/pi/pipekit/package.nix
index 1c00dcd16571..507b81954076 100644
--- a/pkgs/by-name/pi/pipekit/package.nix
+++ b/pkgs/by-name/pi/pipekit/package.nix
@@ -10,7 +10,7 @@ let
   sources = {
     "x86_64-linux" = {
       suffix = "linux_amd64";
-      hash = "sha256-pSiV0Ue7HXb2KD0yJx3o2JB1aXXR4lIU1GUUSwbmNew=";
+      hash = "sha256-8r5yO4UTDuMcOGv7cmQ5CqjSv1uRhGrulybObi3SiPY=";
     };
     "aarch64-linux" = {
       suffix = "linux_arm64";
@@ -22,7 +22,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pipekit";
-  version = "8.6.1";
+  version = "9.1.1";
 
   __structuredAttrs = true;
   strictDeps = true;
