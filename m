From: "infernalknight" <infernal.knight666@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viber: 6.5.5.1481 -> 7.0.0.1035
Date: Mon, 13 Nov 2017 22:13:31 +0000
Message-ID: <31633.patch.0dfe582c5e22@nixpkgs.nixlore.dev>
In-Reply-To: <31633@nixpkgs.nixlore.dev>
References: <31633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31633/commits/0dfe582c5e22e1235d963d0c5708d8e824a64c97
X-GitHub-Login: InfernalKnight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/viber/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index 71d1bccc2b1d..d7e960d2329e 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -7,11 +7,11 @@ assert stdenv.system == "x86_64-linux";
 
 stdenv.mkDerivation rec {
   name = "viber-${version}";
-  version = "6.5.5.1481";
+  version = "7.0.0.1035";
 
   src = fetchurl {
     url = "http://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
-    sha256 = "0gvpaprfki04x66ga2ljksspdxd4cz455h92a7i2dnd69w1kik5s";
+    sha256 = "06mp2wvqx4y6rd5gs2mh442qcykjrrvwnkhlpx0lara331i2p0lj";
   };
 
   buildInputs = [ dpkg makeWrapper ];
