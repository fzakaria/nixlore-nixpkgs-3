From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtools: 4.0.50 -> 4.0.51
Date: Wed, 30 Dec 2026 20:41:38 +0000
Message-ID: <609565.patch.6ee024142c3f@nixpkgs.nixlore.dev>
In-Reply-To: <609565@nixpkgs.nixlore.dev>
References: <609565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609565/commits/6ee024142c3f66daaaba6fd6afa61fded29e50b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index 083aa524c362..158b49737cac 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mtools";
-  version = "4.0.50";
+  version = "4.0.51";
 
   src = fetchurl {
     url = "mirror://gnu/mtools/mtools-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-86WObPwmNLA8JARCVI47ABA2kjV6/Cjh5xBHRN1keLU=";
+    hash = "sha256-V3Hh1AD/dU/Mttsx0saebCRu9IxCfxM4hEdH7IXqpbA=";
   };
 
   outputs = [
