From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] sselp: Updates homepage URL.
Date: Mon, 01 Jan 2018 04:13:32 +0000
Message-ID: <33263.patch.6e248d6e3450@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263/commits/6e248d6e3450e1a98210e273235a5f4f74c5fdc1
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit automatically fixes the following problem:

> Homepage link "http://tools.suckless.org/sselp" is a permanent redirect to
> "https://tools.suckless.org/sselp" and should be updated

(Commit automatically made using repology-autofixer)
---
 pkgs/tools/X11/sselp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/sselp/default.nix b/pkgs/tools/X11/sselp/default.nix
index 33a0deedafac..10b0dfff9bf8 100644
--- a/pkgs/tools/X11/sselp/default.nix
+++ b/pkgs/tools/X11/sselp/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = http://tools.suckless.org/sselp;
+    homepage = https://tools.suckless.org/sselp;
     description = "Prints the X selection to stdout, useful in scripts";
     license = stdenv.lib.licenses.mit;
     maintainers = [stdenv.lib.maintainers.magnetophon ];
