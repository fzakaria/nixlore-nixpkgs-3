From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] Update tinc 1.1-git
Date: Wed, 27 Aug 2014 14:48:56 +0000
Message-ID: <3816.patch.507945bb1780@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/507945bb1780ed670dc2c173712270e9295236cb
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/1.1-git.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/tinc/1.1-git.nix b/pkgs/tools/networking/tinc/1.1-git.nix
index dd80a094f818..33ca546e1f75 100644
--- a/pkgs/tools/networking/tinc/1.1-git.nix
+++ b/pkgs/tools/networking/tinc/1.1-git.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchgit {
     url = "https://github.com/gsliepen/tinc.git";
-    rev = "09e000ba54fd4a4ffe3e5c15ee7aeadac35d6996";
-    sha256 = "7f56b7a026776966ca9e7ebabde3659168fde305ad3af5b8605adc4e066000f6";
+    rev = "ac11a79ba7d56e8c770b3dd4c503b9243c4ea4e3";
+    sha256 = "28aa626feaa44fd0aec8b4a7d99288475e278730c92003553eb54f22bd5e228a";
   };
 
   buildInputs = [ ncurses zlib libtool lzo readline openssl autoconf automake gcc gettext texinfo];
