From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] mesa: 26.3.2 -> 26.3.3
Date: Thu, 24 Dec 2026 09:41:09 +0000
Message-ID: <606832.patch.e31aa8b8c4bf@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e31aa8b8c4bfa8f531920173eba14c166f774200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/mesa/mesa/-/compare/mesa-26.3.2...26.3.3

Changelog: https://docs.mesa3d.org/relnotes/26.3.3.html
(cherry picked from commit 6be219643d0691adae8435e31f42c9576f8aed52)
---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 44001eb13531..4ceab727e527 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.3.2";
+  version = "26.3.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-wPsP2RYGE27TbdrGFUAe6C8FUXP3L3uw7Qp4BEOzpCI=";
+    hash = "sha256-RM7Va2Y6+VseO6kyV25clarqGbwvU4iqVPb7TQzLHzE=";
   };
 
   meta = {
