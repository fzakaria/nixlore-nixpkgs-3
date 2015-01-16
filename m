From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xbrightness: remove unnecessary x11 parameter
Date: Fri, 16 Jan 2015 06:11:29 +0000
Message-ID: <5801.patch.a8507494479c@nixpkgs.nixlore.dev>
In-Reply-To: <5801@nixpkgs.nixlore.dev>
References: <5801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5801/commits/a8507494479c664e994bfd52bbe5c2daf8865efa
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xbrightness/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xbrightness/default.nix b/pkgs/tools/X11/xbrightness/default.nix
index 9b7094cb1c74..cb10718a11b9 100644
--- a/pkgs/tools/X11/xbrightness/default.nix
+++ b/pkgs/tools/X11/xbrightness/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, x11, xlibs }:
+{ stdenv, fetchurl, xlibs }:
 
 stdenv.mkDerivation {
 
