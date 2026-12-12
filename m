From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] xterm: 413 -> 414
Date: Sat, 12 Dec 2026 15:19:46 +0000
Message-ID: <601400.patch.97bde840c47d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/97bde840c47d3bcb249caff68113f158d3ebf5d2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151946.lLl5FcG2lRGPTvLEhrxpEfSif_kvW29f0NCV1EO5s88@z>

Changes: https://invisible-island.net/xterm/xterm.log.html#xterm_414
---
 pkgs/by-name/xt/xterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index a2e80184a79c..41d3ca054c50 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xterm";
-  version = "413";
+  version = "414";
 
   src = fetchurl {
     urls = [
       "https://invisible-island.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
       "https://invisible-mirror.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-x/a23Zrqto6M8j8VKxCjnTZinI6BtQFwOYAkJkTeCG4=";
+    hash = "sha256-HFGzH6BeB8xNnxjXKxzrXLe+u2V1EY+Z5v4lOUZ60rQ=";
   };
 
   patches = [ ./sixel-256.support.patch ];
