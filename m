From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merecat: remove fgaz from maintainers
Date: Fri, 01 Jan 2027 17:53:39 +0000
Message-ID: <610234.patch.59dfc717a7c7@nixpkgs.nixlore.dev>
In-Reply-To: <610234@nixpkgs.nixlore.dev>
References: <610234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610234/commits/59dfc717a7c78cbb81163ecabddd63f14de6f0f7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101175339.eQQnwwzpFoi_vuGaVzxWzIVKZEXhIJBgcMqa8ow7Q2c@z>

---
 pkgs/by-name/me/merecat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/merecat/package.nix b/pkgs/by-name/me/merecat/package.nix
index 281863f21309..c13e09dd9dda 100644
--- a/pkgs/by-name/me/merecat/package.nix
+++ b/pkgs/by-name/me/merecat/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small and made-easy HTTP/HTTPS server based on Jef Poskanzer's thttpd";
     homepage = "https://troglobit.com/projects/merecat/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     # Strange header and/or linker errors
     broken = stdenv.hostPlatform.isDarwin;
