From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/53] gnome3.gnome-desktop: 3.34.5 -> 3.34.7
Date: Sat, 25 Apr 2020 00:09:39 +0000
Message-ID: <85974.patch.59d6429ceb6d@nixpkgs.nixlore.dev>
In-Reply-To: <85974@nixpkgs.nixlore.dev>
References: <85974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85974/commits/59d6429ceb6d07762b285326fb9b6fcbe75168b1
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/gnome-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix b/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
index 618a0b4cfb91..24f556e46550 100644
--- a/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-desktop";
-  version = "3.34.5";
+  version = "3.34.7";
 
   outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-desktop/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "08gsnbhfh0kc1g0gbdkrxw9c6cvpjf8qv4nr4w92f7bjxlxj04zg";
+    sha256 = "155yzxzf2b1jxg8gy2vzv09g2hbfn03m8gd53d3v4v9irjlpar8q";
   };
 
   nativeBuildInputs = [
