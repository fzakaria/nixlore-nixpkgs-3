From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: 5.9.2 -> 5.9.3
Date: Sun, 27 Dec 2026 08:25:25 +0000
Message-ID: <607957.patch.600c0e741942@nixpkgs.nixlore.dev>
In-Reply-To: <607957@nixpkgs.nixlore.dev>
References: <607957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607957/commits/600c0e741942d18da6c6aff6568b11c5b312e2fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 856b0b124c72910e8591aa50b44e630457c87cba)
---
 pkgs/by-name/zs/zsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 5230b94e23b5..be048f1a13c5 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsh";
-  version = "5.9.2";
+  version = "5.9.3";
   outputs = [
     "out"
     "doc"
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/zsh/zsh-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-NvpzQ3S0R4NYLOwJvNZ4IuL5ksd57BYkq1WW3weNL4E=";
+    sha256 = "sha256-RgoHWRCXqrGW2ovvrWlB6Ulb2EEtFHDi/D+sa3TUDCY=";
   };
 
   patches = [
