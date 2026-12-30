From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgconf-unwrapped: 3.0.11 -> 3.0.12
Date: Wed, 30 Dec 2026 08:31:04 +0000
Message-ID: <609335.patch.e7fb197fba32@nixpkgs.nixlore.dev>
In-Reply-To: <609335@nixpkgs.nixlore.dev>
References: <609335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609335/commits/e7fb197fba32a9a0daa9f66a651e9b46802a38e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkgconf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index a9b3841b37cc..59da1317a13a 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkgconf";
-  version = "3.0.11";
+  version = "3.0.12";
 
   # fetchFromGitHub isn't used because it's unavailable during bootstrapping
   src = fetchurl {
     url = "https://github.com/pkgconf/pkgconf/archive/refs/tags/pkgconf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0sigll1bgNzEVMyZmtXtuL+8TY5lzeem8Zpct+yvM3c=";
+    hash = "sha256-+27C9l2jpY6FX+zqiM9+wze7XqsZD7bDZ3WHQKuokwg=";
   };
 
   outputs = [
