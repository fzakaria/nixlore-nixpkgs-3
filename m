From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clboss: 0.17.3 -> 0.17.4
Date: Tue, 29 Dec 2026 00:31:57 +0000
Message-ID: <608745.patch.304228efaf7f@nixpkgs.nixlore.dev>
In-Reply-To: <608745@nixpkgs.nixlore.dev>
References: <608745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608745/commits/304228efaf7fd4c46e2519cf781d26febbf67bad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clboss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clboss/package.nix b/pkgs/by-name/cl/clboss/package.nix
index 948567cfd779..ee7c459259a4 100644
--- a/pkgs/by-name/cl/clboss/package.nix
+++ b/pkgs/by-name/cl/clboss/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clboss";
-  version = "0.17.3";
+  version = "0.17.4";
 
   # The release tarball includes the pre-generated file `commit_hash.h` that is required for building
   src = fetchzip {
     url = "https://github.com/ksedgwic/clboss/releases/download/v${finalAttrs.version}/clboss-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-KAe9E1C68afnwKYyvPJubcKHNhJiIAqPH4/hQxk9Ugw=";
+    hash = "sha256-T27Klmb2ngqItRQmPSjT1KqCjO5EdYuD3KP+8nf8hX8=";
   };
 
   strictDeps = true;
