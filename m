From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2-gnutls: 1.27.0 -> 1.27.1
Date: Sat, 02 Jan 2027 04:38:38 +0000
Message-ID: <610432.patch.1bfcad5e5228@nixpkgs.nixlore.dev>
In-Reply-To: <610432@nixpkgs.nixlore.dev>
References: <610432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610432/commits/1bfcad5e52286e0e9a1b8ec3812056d909efae03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngtcp2-gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngtcp2-gnutls/package.nix b/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
index f4c34376938a..e2df3508453b 100644
--- a/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
+++ b/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngtcp2";
-  version = "1.27.0";
+  version = "1.27.1";
 
   src = fetchFromGitHub {
     owner = "ngtcp2";
     repo = "ngtcp2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FlFLVTRIUZ4bSbR9pxvIPgiGX6vrcSPfYiFfpOvn55I=";
+    hash = "sha256-FWcZbOBsbovVl/DHpXVEKgF+GA06pdGFnN7N9m5CTyw=";
   };
 
   outputs = [
