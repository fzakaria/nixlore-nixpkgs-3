From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/49] bdf2psf: 1.249 -> 1.250
Date: Mon, 14 Dec 2026 21:10:51 +0000
Message-ID: <602490.patch.3594d49bd3aa@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/3594d49bd3aa6689af9d28644b3b9b3837eb637d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211051.pmAjJigLVlBWm3e8i-MkYCHo_I-7G-2nJUpSpO2HiAs@z>

---
 pkgs/by-name/bd/bdf2psf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bd/bdf2psf/package.nix b/pkgs/by-name/bd/bdf2psf/package.nix
index c3961a27967a..6758b990f1b4 100644
--- a/pkgs/by-name/bd/bdf2psf/package.nix
+++ b/pkgs/by-name/bd/bdf2psf/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bdf2psf";
-  version = "1.249";
+  version = "1.250";
 
   src = fetchurl {
     url = "mirror://debian/pool/main/c/console-setup/bdf2psf_${finalAttrs.version}_all.deb";
-    sha256 = "sha256-7qfp9gq+7klgcTuETw2XFT3AWV5bSNMnrnziqL8k2PE=";
+    sha256 = "sha256-a4M3mKA5wwSQvusfVFrkdbzpqU+J300C8yUt6zsgdoc=";
   };
 
   nativeBuildInputs = [ dpkg ];
