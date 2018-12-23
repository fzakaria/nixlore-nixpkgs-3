From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] #52728 Palemoon 28.6.0.1 (from binary tarball)
Date: Sun, 23 Dec 2018 16:11:23 +0000
Message-ID: <52728.patch.15b251e4ed1c@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/15b251e4ed1cf3ba0c1ef5e87d1de16d13b96aa2
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/palemoon-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index 11eb9103e26a..c381b933161c 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -12,11 +12,11 @@ in
 
 stdenv.mkDerivation rec {
   name = "palemoon-bin-${version}";
-  version = "28.5.2";
+  version = "28.6.0.1";
 
   src = fetchurl {
     url = "https://linux.palemoon.org/datastore/release/palemoon-${version}.${arch}.tar.bz2";
-    sha256 = "0r1vl2z4dd47d454ba7k7748x6bir1l23wbivjrbxvmiwar5z1ak";
+    sha256 = "0diggv9q9rhas2lyvq6zp8lbkqqgkfydimph9c0d9asrbn40m6ss";
   };
   outputs = [ "out" "orig" ];
   sourceRoot = ".";
