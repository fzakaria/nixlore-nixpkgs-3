From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moosefs: 4.59.2 -> 4.59.3
Date: Mon, 28 Dec 2026 23:10:35 +0000
Message-ID: <608710.patch.c524ff276a3d@nixpkgs.nixlore.dev>
In-Reply-To: <608710@nixpkgs.nixlore.dev>
References: <608710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608710/commits/c524ff276a3de97362aa37256183d3558f26de94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moosefs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moosefs/package.nix b/pkgs/by-name/mo/moosefs/package.nix
index 710e0626ad00..12f68d3c3aa8 100644
--- a/pkgs/by-name/mo/moosefs/package.nix
+++ b/pkgs/by-name/mo/moosefs/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "moosefs";
-  version = "4.59.2";
+  version = "4.59.3";
 
   src = fetchFromGitHub {
     owner = "moosefs";
     repo = "moosefs";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kWJI0lsVy4KmCIUbuIHswuN/lnMgG/eR6goya+keoy0=";
+    sha256 = "sha256-lLt0f7npCKZQhom7+aca/Le2bCm4Hy7yANRMaDu8B84=";
   };
 
   nativeBuildInputs = [
