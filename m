From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] #52728 Palemoon 28.3.0 (from binary tarball)
Date: Sun, 23 Dec 2018 16:11:19 +0000
Message-ID: <52728.patch.d93203ce75c5@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/d93203ce75c52fd689234bd026198d321e486185
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index 64e04b1ad567..e6296d786a91 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://linux.palemoon.org/datastore/release/palemoon-${version}.${arch}.tar.bz2";
-    sha256 = "f1a6a54238a658d645149736e21074c51a1c770ad0b084500b8489f807eb700d";
+    sha256 = "1s1mjsg0y8lzj6f8qxyakdz0xd2ip43pi0i2psk4fkvc7rjvpn0x";
   };
   outputs = [ "out" "orig" ];
   sourceRoot = ".";
