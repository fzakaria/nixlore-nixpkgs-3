From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talloc: 2.5.0 -> 2.6.0
Date: Fri, 18 Dec 2026 03:37:55 +0000
Message-ID: <604048.patch.289c2056f6a1@nixpkgs.nixlore.dev>
In-Reply-To: <604048@nixpkgs.nixlore.dev>
References: <604048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604048/commits/289c2056f6a143163a6df863877d2b790252853b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/talloc/package.nix b/pkgs/by-name/ta/talloc/package.nix
index 18ef965c996f..77fc4b86b58b 100644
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
 
   strictDeps = true;
