From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] netcdf: removed unused configure flag
Date: Sat, 22 Nov 2014 02:40:21 +0000
Message-ID: <5078.patch.becfb1f17113@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/becfb1f17113c1542e27fd237c584d39c103e134
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index 2512c17ae924..505c9b5c0d97 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation rec {
     configureFlags = [
         "--enable-netcdf-4"
         "--enable-dap"
-        "--with-udunits"
         "--enable-shared"
     ];
 }
