From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] libmng: convert to sri hash
Date: Sun, 27 Dec 2026 04:25:57 +0000
Message-ID: <607904.patch.c3c36ebf69a4@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/c3c36ebf69a406dbafe6eed18d3301864baa4938
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmng/package.nix b/pkgs/by-name/li/libmng/package.nix
index 3d9d9dee4165..d643cbf30615 100644
--- a/pkgs/by-name/li/libmng/package.nix
+++ b/pkgs/by-name/li/libmng/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/libmng/libmng-${finalAttrs.version}.tar.xz";
-    sha256 = "1lvxnpds0vcf0lil6ia2036ghqlbl740c4d2sz0q5g6l93fjyija";
+    hash = "sha256-SkYv3UjUvILB16IRBsihi2L4zABCRUMjBY5toNu1fdM=";
   };
 
   outputs = [
