From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _86box-with-roms: fix hash mismatch
Date: Thu, 31 Dec 2026 01:47:35 +0000
Message-ID: <609676.patch.82e1ee658ba3@nixpkgs.nixlore.dev>
In-Reply-To: <609676@nixpkgs.nixlore.dev>
References: <609676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609676/commits/82e1ee658ba3d5c3cbb6f226626161627f3faa1d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_8/_86box/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
index 8ced07d0f7ef..f2ecfa7aeb15 100644
--- a/pkgs/by-name/_8/_86box/package.nix
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "86Box";
       repo = "roms";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-AjFxyxW6Op4w637k5AXPtibqablVoPK03Axh2h2JWdI=";
+      hash = "sha256-yXo7Rjpzgdfe8p9yyw97YhDW+wkhjL3yPk0fUy8Vx6I=";
     };
     updateScript = ./update.sh;
   };
