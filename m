From: "Christine Dodrill" <me@christine.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] development/libraries/libdap: fix hash
Date: Sat, 14 Mar 2020 00:50:26 +0000
Message-ID: <82521.patch.aa61e722b041@nixpkgs.nixlore.dev>
In-Reply-To: <82521@nixpkgs.nixlore.dev>
References: <82521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82521/commits/aa61e722b041ce60dd71f9e6f3f5a474db9f7211
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdap/default.nix b/pkgs/development/libraries/libdap/default.nix
index baf938944201..4763e5983f95 100644
--- a/pkgs/development/libraries/libdap/default.nix
+++ b/pkgs/development/libraries/libdap/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.opendap.org/pub/source/${pname}-${version}.tar.gz";
-    sha256 = "17j6ca2qsp69a91lm11mwbs4l8q13xqcdz60l94avl5krymrqg47";
+    sha256 = "15jysnsmdjs7q4iafb4qzq4b76cfyvmbxgcxnqg4sr0x4bplwfnb";
   };
 
   meta = with stdenv.lib; {
