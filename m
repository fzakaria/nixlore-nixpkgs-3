From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: 414 -> 415
Date: Wed, 30 Dec 2026 09:08:10 +0000
Message-ID: <609347.patch.1d91f03b86ed@nixpkgs.nixlore.dev>
In-Reply-To: <609347@nixpkgs.nixlore.dev>
References: <609347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609347/commits/1d91f03b86ed8143b989414469ac53caf5f6b79c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index b39e4ab1b517..726c15568c80 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xterm";
-  version = "414";
+  version = "415";
 
   src = fetchurl {
     urls = [
       "https://invisible-island.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
       "https://invisible-mirror.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-HFGzH6BeB8xNnxjXKxzrXLe+u2V1EY+Z5v4lOUZ60rQ=";
+    hash = "sha256-5J5zUWnOhPH544n16EhidA8MyYcRu4H2uSYOQZkL2Yk=";
   };
 
   patches = [ ./sixel-256.support.patch ];
