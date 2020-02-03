From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seabios: Update src URL
Date: Mon, 03 Feb 2020 20:54:04 +0000
Message-ID: <79181.patch.a8133fc012c7@nixpkgs.nixlore.dev>
In-Reply-To: <79181@nixpkgs.nixlore.dev>
References: <79181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79181/commits/a8133fc012c732366146a4f6b2da5ac6bfce8766
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coreboot/coreboot.git endorses seabios.org as
the official seabios website since Stefan Reinauer's 2011 commit
f58b63d6dc30e9400002fd0e791948a6be4384ef.

(Content hash is unchanged because content is identical.)
---
 pkgs/applications/virtualization/seabios/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/seabios/default.nix b/pkgs/applications/virtualization/seabios/default.nix
index 32528627a3c8..fc322f7979ab 100644
--- a/pkgs/applications/virtualization/seabios/default.nix
+++ b/pkgs/applications/virtualization/seabios/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   version = "1.11.0";
 
   src = fetchurl {
-    url = "http://code.coreboot.org/p/seabios/downloads/get/${pname}-${version}.tar.gz";
+    url = "https://www.seabios.org/downloads/${pname}-${version}.tar.gz";
     sha256 = "1xwvp77djxbxbxg82hzj26pv6zka3556vkdcp09hnfwapcp46av2";
   };
 
