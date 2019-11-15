From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ! rec not needed
Date: Fri, 15 Nov 2019 15:46:03 +0000
Message-ID: <73461.patch.12b9f6b305df@nixpkgs.nixlore.dev>
In-Reply-To: <73461@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461/commits/12b9f6b305df27f82e5eaf322dbf81d4dbea407f
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/pplatex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
index d815c0b3fe1e..f7165993798d 100644
--- a/pkgs/tools/typesetting/tex/pplatex/default.nix
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, cmake, pkgconfig, pcre }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pplatex";
   version = "unstable-2015-09-14";
 
