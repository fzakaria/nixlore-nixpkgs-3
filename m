From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kwi: 0.2.0 -> 0.3.0
Date: Wed, 23 Dec 2026 10:40:05 +0000
Message-ID: <606347.patch.ff774824614e@nixpkgs.nixlore.dev>
In-Reply-To: <606347@nixpkgs.nixlore.dev>
References: <606347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606347/commits/ff774824614e5e41a624124340dbc30007a9bd58
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223104005.xlWh784rrB0S0RjW_7FFcXm5Y3dfKq-KuZGsrIBwgg8@z>

---
 pkgs/by-name/kw/kwi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kw/kwi/package.nix b/pkgs/by-name/kw/kwi/package.nix
index 8e9b01d665e7..9dc7ce5b4290 100644
--- a/pkgs/by-name/kw/kwi/package.nix
+++ b/pkgs/by-name/kw/kwi/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kwi";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/kwi/${finalAttrs.version}/kwi-${finalAttrs.version}.tar.xz";
-    hash = "sha256-z35/hSx4r/dtVaZQZJNi5Jg7dFfgTF/LCFrsxYCnrsY=";
+    hash = "sha256-dvjUQmVwShpiyOxrdXY3U9vEZjRNVZfN9M6CNWb20UE=";
   };
 
   __structuredAttrs = true;
