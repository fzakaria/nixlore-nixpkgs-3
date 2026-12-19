From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-blosc2: 3.5.0 -> 3.10.0
Date: Sat, 19 Dec 2026 07:14:35 +0000
Message-ID: <604551.patch.b234270cef7f@nixpkgs.nixlore.dev>
In-Reply-To: <604551@nixpkgs.nixlore.dev>
References: <604551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604551/commits/b234270cef7f04c3d384630664201d90a84fadaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-blosc2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index b96a15785e36..28fcb0e4619f 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "3.5.0";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Q4HGkPdf1xqIVduaFLXlE5z86gD1OisVYJVdz2huhck=";
+    sha256 = "sha256-HYV5gJb32I4VNt3fiYRFf8elsQRyVZr2oG2xq5Dx/nM=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/144170
