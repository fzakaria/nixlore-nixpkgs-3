From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2: 1.26.0 -> 1.27.0
Date: Sun, 20 Dec 2026 15:18:01 +0000
Message-ID: <605084.patch.8f15435d6df3@nixpkgs.nixlore.dev>
In-Reply-To: <605084@nixpkgs.nixlore.dev>
References: <605084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605084/commits/8f15435d6df3eea0938b6e87b807f99b781ae5e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngtcp2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngtcp2/package.nix b/pkgs/by-name/ng/ngtcp2/package.nix
index b3be9612b843..ce90535054bf 100644
--- a/pkgs/by-name/ng/ngtcp2/package.nix
+++ b/pkgs/by-name/ng/ngtcp2/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngtcp2";
-  version = "1.26.0";
+  version = "1.27.0";
 
   src = fetchurl {
     url = "https://github.com/ngtcp2/ngtcp2/releases/download/v${finalAttrs.version}/ngtcp2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-991AnizQ8a9Lx5C+Xjf2BsDoa19pkp0S4hUiCuFPINk=";
+    hash = "sha256-PFZRHLqG8stcj2kl7Q1wx28DFaLox+zZ/zVB+ztrqwA=";
   };
 
   outputs = [
