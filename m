From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] polar-bookshelf: 1.0.2 -> 1.0.4
Date: Wed, 17 Oct 2018 08:00:33 +0000
Message-ID: <48610.patch.16795f042b7a@nixpkgs.nixlore.dev>
In-Reply-To: <48610@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610/commits/16795f042b7ade63f9eb2a7666b0be024bfa9bbe
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index f9073ee015a1..42b0025f9ff7 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   name = "polar-bookshelf-${version}";
-  version = "1.0.2";
+  version = "1.0.4";
 
   # fetching a .deb because there's no easy way to package this Electron app
   src = fetchurl {
     url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
-    sha256 = "0fz34qvd7zp5rd5rqljwhq8ya9x29cq5h8axb82z369nkbi1xpbs";
+    sha256 = "1lqzkknllvvicw3lpb9f3pibcrwak47j0b5lcbglml816s189q9x";
   };
 
   buildInputs = [
