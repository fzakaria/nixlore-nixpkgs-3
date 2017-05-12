From: "Marc Nickert" <marcnnn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtiff 4.0.7-5 to 4.0.7-6 hash fix
Date: Fri, 12 May 2017 16:09:32 +0000
Message-ID: <25742.patch.824da5bdb7ce@nixpkgs.nixlore.dev>
In-Reply-To: <25742@nixpkgs.nixlore.dev>
References: <25742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25742/commits/824da5bdb7ce2a0561ab6493ace3b56b8324df43
X-GitHub-Login: marcnnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index a5f67da9d109..708867f73d6e 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
       # https://lwn.net/Vulnerabilities/711777/
       debian = fetchurl {
         url = http://http.debian.net/debian/pool/main/t/tiff/tiff_4.0.7-6.debian.tar.xz;
-        sha256 = "9c9048c28205bdbeb5ba36c7a194d0cd604bd137c70961607bfc8a079be5fa31";
+        sha256 = "0cgswndhg2pwgdh622f76z8lnq6ds2aa3irnpasvxg85hb14i44w";
       };
     in ''
       tar xf '${debian}'
