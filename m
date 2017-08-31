From: "Servilio Afre Puentes" <afrepues@sharcnet.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmime: updated home and description
Date: Thu, 31 Aug 2017 14:57:26 +0000
Message-ID: <28794.patch.ddaa696a4e5c@nixpkgs.nixlore.dev>
In-Reply-To: <28794@nixpkgs.nixlore.dev>
References: <28794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28794/commits/ddaa696a4e5c29b22ea26efeb9e69ee8cdf5bf5b
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GMime home has moved to Github as the list of commits clearly shows,
i.e.:

  https://github.com/jstedfast/gmime/commit/b5cbc68a67956643862d894f0e9c95a0eb803f3b

The description is updated as well to be closer to the one used there
and over at gnome.org.
---
 pkgs/development/libraries/gmime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gmime/default.nix b/pkgs/development/libraries/gmime/default.nix
index e908c9b5b134..a01f3890453c 100644
--- a/pkgs/development/libraries/gmime/default.nix
+++ b/pkgs/development/libraries/gmime/default.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = http://spruce.sourceforge.net/gmime/;
-    description = "A C/C++ library for manipulating MIME messages";
+    homepage = https://github.com/jstedfast/gmime/;
+    description = "A C/C++ library for creating, editing and parsing MIME messages and structures";
     maintainers = [ stdenv.lib.maintainers.chaoflow ];
     platforms = stdenv.lib.platforms.unix;
   };
