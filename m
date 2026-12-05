From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/68] rPackages.rmoriedata: fix build
Date: Sat, 05 Dec 2026 20:28:41 +0000
Message-ID: <598093.patch.a0c40a395b4e@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/a0c40a395b4e7452b06b14440c627e31e24ce48a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202841.wyDrj4rpzAxstapET-_RC6KwEcHysRcd_3hud6cmZzc@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a3bb1cd2fc50..8f9f2428852f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1820,6 +1820,7 @@ let
     ];
     rmatio = [ pkgs.zlib ];
     rmoriebricklayer = [ pkgs.curl ];
+    rmoriedata = [ pkgs.zlib ];
     rmumps = with pkgs; [ zlib ];
     rrd = [ pkgs.rrdtool ];
     rsbml = [ pkgs.libsbml ];
