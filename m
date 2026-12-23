From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] talloc: 2.5.0 -> 2.6.0
Date: Wed, 23 Dec 2026 22:38:14 +0000
Message-ID: <606678.patch.a72df4895840@nixpkgs.nixlore.dev>
In-Reply-To: <606678@nixpkgs.nixlore.dev>
References: <606678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606678/commits/a72df4895840778c84c73893e39ee0d42d9ddc53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 289c2056f6a143163a6df863877d2b790252853b)
---
 pkgs/by-name/ta/talloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/talloc/package.nix b/pkgs/by-name/ta/talloc/package.nix
index fe340fe53425..287ccc38ba63 100644
--- a/pkgs/by-name/ta/talloc/package.nix
+++ b/pkgs/by-name/ta/talloc/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "talloc";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchurl {
     url = "mirror://samba/talloc/talloc-${version}.tar.gz";
-    sha256 = "sha256-kSr6I3UQrlQqdzOZjrGKErzaNatnKcji3bQ+jQ66sAc=";
+    sha256 = "sha256-JuTPqvN++SS0UwefzAjvXethLK9lebEf4p6+3W9g2T0=";
   };
 
   nativeBuildInputs = [
