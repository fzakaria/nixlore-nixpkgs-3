From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] xterm: 412 -> 413
Date: Thu, 24 Dec 2026 09:41:16 +0000
Message-ID: <606832.patch.90a3c3eb4b93@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/90a3c3eb4b93d38533f5bd63aa24e3569d2da9f8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094116.UDcD9_fqA17c2ljDFdtuU_MyJMaNbxZSLG986Tie8sE@z>

Changes: https://invisible-island.net/xterm/xterm.log.html#xterm_413
(cherry picked from commit 62d5597cdc0ba41b7cda5cb26b18a165d184ebbd)
---
 pkgs/by-name/xt/xterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 09a33cd070bd..a2e80184a79c 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xterm";
-  version = "412";
+  version = "413";
 
   src = fetchurl {
     urls = [
       "https://invisible-island.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
       "https://invisible-mirror.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-tIvHgMHLwU9tiSafflk3Eq9glYdpYNZQvii1Xl2tZaY=";
+    hash = "sha256-x/a23Zrqto6M8j8VKxCjnTZinI6BtQFwOYAkJkTeCG4=";
   };
 
   patches = [ ./sixel-256.support.patch ];
