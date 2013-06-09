From: "Benjamin Cahill" <ben@benjamincahill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmlint: Remove unneeded dependency
Date: Sun, 09 Jun 2013 18:37:40 +0000
Message-ID: <605.patch.923b3d032dae@nixpkgs.nixlore.dev>
In-Reply-To: <605@nixpkgs.nixlore.dev>
References: <605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605/commits/923b3d032daeaa740bc8632de3bd78b17d2ffc46
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rmlint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index 993e20c7beba..a1cf21aa64a1 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, glibc }:
+{ fetchurl, stdenv }:
 
 stdenv.mkDerivation rec {
   name = "rmlint-1.0.8";
