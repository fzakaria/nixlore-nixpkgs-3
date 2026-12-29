From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] tclvfs: use GitHub homepage
Date: Tue, 29 Dec 2026 04:38:00 +0000
Message-ID: <608802.patch.b38e45aec0d2@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/b38e45aec0d26487f09e160af8858de19bee01bd
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
index cad767f9e3a9..3f55782e8330 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclvfs/package.nix
@@ -15,7 +15,7 @@ mkTclDerivation {
 
   meta = {
     description = "Tcl extension that exposes Tcl's Virtual File System (VFS) subsystem to the script level";
-    homepage = "https://www.tcl-lang.org/";
+    homepage = "https://github.com/tcl-mirror/tclvfs";
     license = lib.licenses.tcltk;
     longDescription = ''
       The TclVfs project aims to provide an extension to the Tcl language which
