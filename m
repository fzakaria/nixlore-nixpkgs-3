From: "wucke13" <wucke13+github@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/li/linuxcnc/package.nix
Date: Sat, 25 Apr 2026 13:03:14 +0000
Message-ID: <513364.patch.ed6ebdb1540f@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364/commits/ed6ebdb1540f15db88f6825c7f5e0bfbe5336c1b
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/li/linuxcnc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
index e59a9cf6c41f..46e0a622a591 100644
--- a/pkgs/by-name/li/linuxcnc/package.nix
+++ b/pkgs/by-name/li/linuxcnc/package.nix
@@ -276,7 +276,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   hardeningDisable = [ "all" ];
-  enableParalellBuilding = true;
+  enableParallelBuilding = true;
 
   installTargets = "install install-menu";
 
