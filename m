From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] xterm: 413 -> 414
Date: Thu, 24 Dec 2026 09:42:15 +0000
Message-ID: <606832.patch.0ea00b6eaccb@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0ea00b6eaccbd6e626da0c93fee061fb6c4fa096
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094215.-jLh7DL1-352NzMhRsZfU54KnUdjNvO-bJ90d6bn2EE@z>

Changes: https://invisible-island.net/xterm/xterm.log.html#xterm_414
(cherry picked from commit 97bde840c47d3bcb249caff68113f158d3ebf5d2)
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
