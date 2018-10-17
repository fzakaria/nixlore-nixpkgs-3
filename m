From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Fix typo in URL
Date: Wed, 17 Oct 2018 08:00:32 +0000
Message-ID: <48610.patch.6ebe0ef1377a@nixpkgs.nixlore.dev>
In-Reply-To: <48610@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610/commits/6ebe0ef1377afdc93265d45b0a04e4d37af8cd96
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index 0c6deb1c6357..f9073ee015a1 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   # fetching a .deb because there's no easy way to package this Electron app
   src = fetchurl {
-    url = "https://github.com/burtonator/polar-bookshelf/releases/download/${version}/polar-bookshelf-${version}-amd64.deb";
+    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
     sha256 = "0fz34qvd7zp5rd5rqljwhq8ya9x29cq5h8axb82z369nkbi1xpbs";
   };
 
