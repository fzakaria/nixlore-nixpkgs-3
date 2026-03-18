From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suricata: 8.0.7 -> 8.0.9
Date: Wed, 18 Mar 2026 01:31:37 +0000
Message-ID: <500891.patch.624ff7c3fba8@nixpkgs.nixlore.dev>
In-Reply-To: <500891@nixpkgs.nixlore.dev>
References: <500891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500891/commits/624ff7c3fba8927e8c1780799db36f64c8466855
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suricata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index 25e577f0f4d9..e70d4298cc68 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -38,11 +38,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "suricata";
-  version = "8.0.7";
+  version = "8.0.9";
 
   src = fetchurl {
     url = "https://www.openinfosecfoundation.org/download/suricata-${finalAttrs.version}.tar.gz";
-    hash = "sha256-qdRqnI9A6B+KbfPswsWpqOjamFh2KZEI2S2lR8ATuow=";
+    hash = "sha256-/PTxInjM4GcGM7kcndh7c9GTnNyGoIVy4PdjLVbc9Rg=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.is64bit [
