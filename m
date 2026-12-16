From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libastyle: 3.6.29 -> 3.6.30
Date: Wed, 16 Dec 2026 01:49:19 +0000
Message-ID: <603025.patch.3fd713d8b3b6@nixpkgs.nixlore.dev>
In-Reply-To: <603025@nixpkgs.nixlore.dev>
References: <603025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603025/commits/3fd713d8b3b6102b86ece7386399d95423396691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astyle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index 2b67ddc95370..1904c35c9ab3 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "astyle";
-  version = "3.6.29";
+  version = "3.6.30";
 
   src = fetchurl {
     url = "mirror://sourceforge/astyle/astyle-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-czCxJ3qvRsr+DffTvwbCpak63K6dtNw/l8nAyXUZMK4=";
+    hash = "sha256-ADbHm57BJ8JlCkRdZ+NI6zfk4swpofDarG7Cy3sdx5M=";
   };
 
   nativeBuildInputs = [ cmake ];
