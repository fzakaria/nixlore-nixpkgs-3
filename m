From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libguestfs-appliance: 1.56.0 -> 1.61.7
Date: Sat, 26 Dec 2026 18:36:54 +0000
Message-ID: <607728.patch.03848189b5b5@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728/commits/03848189b5b52369a6dddee76cfa0f55d296a2b2
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226183654.hy0v64OvBxO5y0zv8iA2bCWDkOUpHHLnJDXBTbyomUk@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libguestfs-appliance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index c6e6274dbd8c..20d5b9f84384 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "libguestfs-appliance";
-  version = "1.56.0";
+  version = "1.61.7";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-YbJlNaogMyutdtc7d+etyJvdd//yE8tedsZfkGXJr54=";
+    hash = "sha256-VNkbmpqUoYZHf2dUNT0f8mJ5QVu+0kRDB5rNqutXyS8=";
   };
 
   installPhase = ''
