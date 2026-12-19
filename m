From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: 10.49 -> 10.50
Date: Sat, 19 Dec 2026 18:25:35 +0000
Message-ID: <604750.patch.94c0ff18eba2@nixpkgs.nixlore.dev>
In-Reply-To: <604750@nixpkgs.nixlore.dev>
References: <604750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604750/commits/94c0ff18eba230a9a76ce60f689210956e77c902
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 725141ee83f3262a3015c5a558e33bdae9792451)
---
 pkgs/by-name/pc/pcre2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
index ee476090840f..13ca5a52ff5a 100644
--- a/pkgs/by-name/pc/pcre2/package.nix
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcre2";
-  version = "10.49";
+  version = "10.50";
 
   src = fetchurl {
     url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${finalAttrs.version}/pcre2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-U8FW4bpBaiDajmU5XaoTLaDYDnaRBCTKyj/Nrngx04Q=";
+    hash = "sha256-f6sYTRfY8k9S3rTrN4KvdIRUGRPLx1KVxdKSsc+eGh0=";
   };
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
