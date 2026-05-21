From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] dnsmap: fix version date
Date: Thu, 21 May 2026 14:28:18 +0000
Message-ID: <522675.patch.3cf4feb6cb6c@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/3cf4feb6cb6c1528f749157f9349ea347c8ffea6
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/resurrecting-open-source-projects/dnsmap/commit/b5b4b1a7764e141f2551584d9fad3a973951eafe was made at 2024-03-06
---
 pkgs/by-name/dn/dnsmap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnsmap/package.nix b/pkgs/by-name/dn/dnsmap/package.nix
index 1d72d26f2390..30f12c1323ab 100644
--- a/pkgs/by-name/dn/dnsmap/package.nix
+++ b/pkgs/by-name/dn/dnsmap/package.nix
@@ -9,7 +9,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnsmap";
   tag = "0.36";
-  version = "${finalAttrs.tag}-unstable-2024-08-20";
+  version = "${finalAttrs.tag}-unstable-2024-03-06";
 
   src = fetchFromGitHub {
     owner = "resurrecting-open-source-projects";
