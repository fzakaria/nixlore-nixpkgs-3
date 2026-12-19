From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: 10.49 -> 10.50
Date: Sat, 19 Dec 2026 18:25:45 +0000
Message-ID: <604751.patch.742c963a3698@nixpkgs.nixlore.dev>
In-Reply-To: <604751@nixpkgs.nixlore.dev>
References: <604751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604751/commits/742c963a36987be41ad42e048b6e1647d722b840
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 725141ee83f3262a3015c5a558e33bdae9792451)
---
 pkgs/by-name/pc/pcre2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
index 084cf6589734..5e87a95f4bf0 100644
--- a/pkgs/by-name/pc/pcre2/package.nix
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcre2";
-  version = "10.49";
+  version = "10.50";
 
   src = fetchurl {
     url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${finalAttrs.version}/pcre2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-U8FW4bpBaiDajmU5XaoTLaDYDnaRBCTKyj/Nrngx04Q=";
+    hash = "sha256-f6sYTRfY8k9S3rTrN4KvdIRUGRPLx1KVxdKSsc+eGh0=";
   };
 
   __structuredAttrs = true;
