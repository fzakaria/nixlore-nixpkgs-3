From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] Update pkgs/applications/misc/themix/theme-oomox/default.nix
Date: Wed, 06 May 2020 04:52:53 +0000
Message-ID: <87054.patch.b4bcd6fa04e7@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/b4bcd6fa04e76686792ac356549100d48a51733f
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/themix/theme-oomox/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
index 69111d926fe2..7f21bb9595f7 100644
--- a/pkgs/applications/misc/themix/theme-oomox/default.nix
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -15,13 +15,9 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    (let
-       rev = "b695fcb8d303f804c53d85ad7d6396b0cd2b29b4";
-       sha256 = "0696bvj8pddf34pnljkxbnl2za6ah80a5rmjj89qjs122xg50n0d";
-     in
      fetchpatch {
-       url = "https://github.com/themix-project/oomox-gtk-theme/commit/${rev}.patch";
-       inherit sha256;
+       url = "https://github.com/themix-project/oomox-gtk-theme/commit/b695fcb8d303f804c53d85ad7d6396b0cd2b29b4.patch";
+       sha256 = "0696bvj8pddf34pnljkxbnl2za6ah80a5rmjj89qjs122xg50n0d";
      })
 
     # themix-gui generates customized theme by `cp -r` theme skeleton to
