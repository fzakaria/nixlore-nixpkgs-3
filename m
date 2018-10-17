From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] polar-bookshelf: 1.0.4 -> 1.0.11
Date: Wed, 17 Oct 2018 08:00:35 +0000
Message-ID: <48610.patch.96118fd26b41@nixpkgs.nixlore.dev>
In-Reply-To: <48610@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610/commits/96118fd26b413c0f532cdbde4d8135b046ef7f80
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index d119b01eb41f..d4003c83c841 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   name = "polar-bookshelf-${version}";
-  version = "1.0.4";
+  version = "1.0.11";
 
   # fetching a .deb because there's no easy way to package this Electron app
   src = fetchurl {
     url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
-    sha256 = "1lqzkknllvvicw3lpb9f3pibcrwak47j0b5lcbglml816s189q9x";
+    sha256 = "11rrwd5cr984nhgrib12hx6k74hzgmb3cfk6qnr1l604dk9pqfqx";
   };
 
   buildInputs = [
@@ -85,4 +85,4 @@ stdenv.mkDerivation rec {
     maintainers = [ stdenv.lib.maintainers.noneucat ];
   };
 
-}
\ No newline at end of file
+}
