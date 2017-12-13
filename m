From: "NickBeljaev" <nickbeljaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] solvespace2x w sha
Date: Wed, 13 Dec 2017 23:05:33 +0000
Message-ID: <32651.patch.076b91ccccee@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651/commits/076b91ccccee9fe8948fdee97c5b309af6407217
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/solvespace/2.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/solvespace/2.x.nix b/pkgs/applications/graphics/solvespace/2.x.nix
index b520d3d78fc9..94e53b7b3370 100644
--- a/pkgs/applications/graphics/solvespace/2.x.nix
+++ b/pkgs/applications/graphics/solvespace/2.x.nix
@@ -6,9 +6,10 @@ stdenv.mkDerivation rec {
   name = "solvespace-2.x";
   rev = "b1d87bf284b32e875c8edba592113e691ea10bcd";
   src = fetchgit {
-    url = https://github.com/solvespace/solvespace;
+    url = https://github.com/solvespace/solvespace.git;
     inherit rev;
     fetchSubmodules = true;
+    sha256 = "160qam04pfrwkh9qskfmjkj01wrjwhl09xi6jjxi009yqg3cff9l";
   };
 
   nativeBuildInputs = [
