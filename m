From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Removed trailing period from description.
Date: Thu, 19 Oct 2017 07:32:39 +0000
Message-ID: <30571.patch.c95b4db11b49@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571/commits/c95b4db11b4963bb753483d1f7171d32a64f4e8d
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/modex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
index 5b1ea1b50ce6..d78c836db4c5 100644
--- a/pkgs/development/tools/analysis/modex/default.nix
+++ b/pkgs/development/tools/analysis/modex/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ bison flex ];
 
   meta = {
-    description = "Mechanical extraction of verification models from implementation level C code for spin.";
+    description = "Mechanical extraction of verification models from implementation level C code for spin";
     platforms = stdenv.lib.platforms.all;
     license = stdenv.lib.licenses.free;
     homepage = "http://spinroot.com/modex";
