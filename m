From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsoap: 2.8.148 -> 2.8.149
Date: Wed, 23 Dec 2026 04:08:28 +0000
Message-ID: <606266.patch.0078f5c45fa7@nixpkgs.nixlore.dev>
In-Reply-To: <606266@nixpkgs.nixlore.dev>
References: <606266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606266/commits/0078f5c45fa7e2b5b65aca68751df0861fbae959
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index 5daa5d91c261..97e03b787d5d 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsoap";
-  version = "2.8.148";
+  version = "2.8.149";
 
   src = fetchurl {
     url = "mirror://sourceforge/gsoap2/gsoap_${finalAttrs.version}.zip";
-    hash = "sha256-w+H/Q9+R8tORVwb6bXVgEwENhUp1HcgPf5FxnuHkdSY=";
+    hash = "sha256-cu19mNC2Go5kcFEVy+TaJtGi1TWMxlto99nKQPuIvw8=";
   };
 
   buildInputs = [
