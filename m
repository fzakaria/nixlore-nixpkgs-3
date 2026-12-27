From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clicker: 0.5.2 -> 0.5.3
Date: Sun, 27 Dec 2026 22:00:14 +0000
Message-ID: <608236.patch.200795fd86ba@nixpkgs.nixlore.dev>
In-Reply-To: <608236@nixpkgs.nixlore.dev>
References: <608236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608236/commits/200795fd86bae3770b17c7f2b31022e1dd2c11c7
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clicker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
index b6d02dc3bf7e..c95505d8b88e 100644
--- a/pkgs/by-name/wl/wl-clicker/package.nix
+++ b/pkgs/by-name/wl/wl-clicker/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-clicker";
-  version = "0.5.2";
+  version = "0.5.3";
 
   nativeBuildInputs = [ wayland-scanner ];
   buildInputs = [
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "phoneticalb";
     repo = "wl-clicker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hiy85WSOWo1WviMeAt2UcYdwReI8Gio3hYY5qxt+720=";
+    hash = "sha256-OLwstkFyrucaxwRcLjKP4rFrioVyER3W2E4cwC3BZY4=";
   };
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
