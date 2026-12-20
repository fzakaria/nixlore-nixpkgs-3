From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2-gnutls: 1.26.0 -> 1.27.0
Date: Sun, 20 Dec 2026 15:46:26 +0000
Message-ID: <605099.patch.3d045fe60b11@nixpkgs.nixlore.dev>
In-Reply-To: <605099@nixpkgs.nixlore.dev>
References: <605099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605099/commits/3d045fe60b11c6b68818e42fcc7255ee3ed4dfa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngtcp2-gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngtcp2-gnutls/package.nix b/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
index 1eefb9c265cd..f4c34376938a 100644
--- a/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
+++ b/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngtcp2";
-  version = "1.26.0";
+  version = "1.27.0";
 
   src = fetchFromGitHub {
     owner = "ngtcp2";
     repo = "ngtcp2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jwois2pqZWm5NwFbmQdYtHC5gEKcVYU1iBr0UVV+Wow=";
+    hash = "sha256-FlFLVTRIUZ4bSbR9pxvIPgiGX6vrcSPfYiFfpOvn55I=";
   };
 
   outputs = [
