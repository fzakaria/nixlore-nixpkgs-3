From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] tcl: Set license to licenses.tcltk.
Date: Sun, 09 Sep 2012 05:39:26 +0000
Message-ID: <127.patch.ae32dd91d4fd@nixpkgs.nixlore.dev>
In-Reply-To: <127@nixpkgs.nixlore.dev>
References: <127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127/commits/ae32dd91d4fdf83aa259e58cf2e4e36ce06ca30e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/interpreters/tcl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/tcl/default.nix b/pkgs/development/interpreters/tcl/default.nix
index 060aa3b5a6ba..48755065b992 100644
--- a/pkgs/development/interpreters/tcl/default.nix
+++ b/pkgs/development/interpreters/tcl/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation {
   meta = {
     description = "The Tcl scription language";
     homepage = http://www.tcl.tk/;
+    license = stdenv.lib.licenses.tcltk;
   };
   
   passthru = {
