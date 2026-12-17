From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plus42: 1.5.4 -> 1.5.5
Date: Thu, 17 Dec 2026 12:48:47 +0000
Message-ID: <603756.patch.fa1fbe2ba0b9@nixpkgs.nixlore.dev>
In-Reply-To: <603756@nixpkgs.nixlore.dev>
References: <603756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603756/commits/fa1fbe2ba0b975691cb7102922f4a8dc3e9955c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96d01adf57831b14331c51082e6165a519306ee1)
---
 pkgs/by-name/pl/plus42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
index 4d0b6a39b9d5..c69a52db70c7 100644
--- a/pkgs/by-name/pl/plus42/package.nix
+++ b/pkgs/by-name/pl/plus42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plus42";
-  version = "1.5.4";
+  version = "1.5.5";
 
   src = fetchurl {
     url = "https://thomasokken.com/plus42/upstream/plus42-upstream-${finalAttrs.version}.tgz";
-    hash = "sha256-V50fRDecqSXv7t5Y/TfC9nSQdVUFpUWMV3PIPKhrY4k=";
+    hash = "sha256-kxtAAoTfzLUNyc+I9qHNq34MhVE7YITIQV0IZ64dp/s=";
   };
 
   nativeBuildInputs = [
