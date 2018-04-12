From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/83] lenmus: use wxGTK_3
Date: Thu, 12 Apr 2018 15:55:55 +0000
Message-ID: <38858.patch.e8b29277271d@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/e8b29277271de9c1e45fea29b8951771d48257e1
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lenmus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/lenmus/default.nix b/pkgs/applications/misc/lenmus/default.nix
index 9018a5926424..9e4862ea9717 100644
--- a/pkgs/applications/misc/lenmus/default.nix
+++ b/pkgs/applications/misc/lenmus/default.nix
@@ -2,7 +2,7 @@
 , cmake, boost
 , portmidi, sqlite
 , freetype, libpng, pngpp, zlib
-, wxGTK30, wxsqlite3
+, wxGTK_3, wxsqlite3
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     cmake boost
     portmidi sqlite
     freetype libpng pngpp zlib
-    wxGTK30 wxsqlite3
+    wxGTK_3 wxsqlite3
   ];
 
   meta = with stdenv.lib; {
