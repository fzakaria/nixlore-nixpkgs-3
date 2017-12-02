From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glucose-syrup: Remove unused fetchurl argument
Date: Sat, 02 Dec 2017 05:36:50 +0000
Message-ID: <32247.patch.2d9180124281@nixpkgs.nixlore.dev>
In-Reply-To: <32247@nixpkgs.nixlore.dev>
References: <32247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32247/commits/2d91801242815f08dbbe2a140c1b6e68fb5d07d0
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/glucose/syrup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/glucose/syrup.nix b/pkgs/applications/science/logic/glucose/syrup.nix
index fd59a53fd2ae..30af3216737c 100644
--- a/pkgs/applications/science/logic/glucose/syrup.nix
+++ b/pkgs/applications/science/logic/glucose/syrup.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, glucose }:
+{ stdenv, zlib, glucose }:
 stdenv.mkDerivation rec {
   name = "glucose-syrup-${version}";
   version = glucose.version;
