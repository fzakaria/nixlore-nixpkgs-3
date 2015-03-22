From: "Aistis Raulinaitis" <sheganinans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansi-wl-pprint hash correction
Date: Sun, 22 Mar 2015 05:03:41 +0000
Message-ID: <6927.patch.2ad935bdde89@nixpkgs.nixlore.dev>
In-Reply-To: <6927@nixpkgs.nixlore.dev>
References: <6927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6927/commits/2ad935bdde897ad22cf67aad53853c062904d13e
X-GitHub-Login: sheganinans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index 34204d6462f4..df44501aadd2 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -129,6 +129,6 @@ self: super: {
   # https://github.com/batterseapower/ansi-wl-pprint/issues/13
   ansi-wl-pprint = appendPatch super.ansi-wl-pprint (pkgs.fetchpatch {
     url = "https://github.com/hvr/ansi-wl-pprint/commit/7e489ea6b546899074b1cdccf37d2e49ab313098.patch";
-    sha256 = "111aasm6pb55prldzwzgfffd5zz1npl7akdzcwh2hsri865i1806";
+    sha256 = "0j20cwbph1wg82gfad5a6gfc5gy42cf4vz514jrpfg8d9qvyfhlj";
   });
 }
