From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] zimreader: add license
Date: Sun, 07 Oct 2018 17:06:47 +0000
Message-ID: <48013.patch.cd71e1036b87@nixpkgs.nixlore.dev>
In-Reply-To: <48013@nixpkgs.nixlore.dev>
References: <48013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48013/commits/cd71e1036b874e6c132ee008a4fea356dc10a245
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://phabricator.wikimedia.org/source/openzim/browse/master/zimreader/COPYING
---
 pkgs/tools/text/zimreader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/zimreader/default.nix b/pkgs/tools/text/zimreader/default.nix
index 4271bf095a14..fbd9bc3fa20a 100644
--- a/pkgs/tools/text/zimreader/default.nix
+++ b/pkgs/tools/text/zimreader/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A tool to serve ZIM files using HTTP";
     homepage = http://git.wikimedia.org/log/openzim;
+    license = stdenv.lib.licenses.gpl2;
     maintainers = with stdenv.lib.maintainers; [ robbinch juliendehos ];
     platforms = [ "x86_64-linux" ];
   };
