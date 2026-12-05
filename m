From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/68] rPackages.volumr: fix build
Date: Sat, 05 Dec 2026 20:28:40 +0000
Message-ID: <598093.patch.65f6ef4adf26@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/65f6ef4adf269aaf312f3132151540b2553f4c2e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202840.Tm7UmyZQOibnOlvjgAJrdImhbPrShCPEcSxjQo4ZUHQ@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2ff63f9c7534..a3bb1cd2fc50 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1993,6 +1993,7 @@ let
       zlib
     ];
     vdiffr = [ pkgs.libpng ];
+    volumr = [ pkgs.zlib ];
     webp = [ pkgs.libwebp ];
     websocket = [ pkgs.openssl ];
     writexl = with pkgs; [ zlib ];
