From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] padthv1: 1.5.2 -> 1.5.3
Date: Fri, 18 Dec 2026 00:59:39 +0000
Message-ID: <604016.patch.38761af58491@nixpkgs.nixlore.dev>
In-Reply-To: <604016@nixpkgs.nixlore.dev>
References: <604016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604016/commits/38761af58491eea19a425ca7ac275434cd02999e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/padthv1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/padthv1/package.nix b/pkgs/by-name/pa/padthv1/package.nix
index 7af82f6d0524..c81dcd639599 100644
--- a/pkgs/by-name/pa/padthv1/package.nix
+++ b/pkgs/by-name/pa/padthv1/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "padthv1";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/padthv1/padthv1-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9c6w9UKHi0vo4PEvKlwakxisEfwCP+cYNht5/brymLA=";
+    hash = "sha256-naqrr85gJzx1MqH43vqga4UgxxkNILDN4ux2j4RQV6c=";
   };
 
   nativeBuildInputs = [
