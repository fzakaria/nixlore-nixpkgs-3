From: "Carlos Fernandez Sanz" <carlos@ccextractor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update default.nix
Date: Tue, 08 Oct 2019 01:15:28 +0000
Message-ID: <70692.patch.88e664e03999@nixpkgs.nixlore.dev>
In-Reply-To: <70692@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692/commits/88e664e03999c22bc0ecdbf6cf24b3d76564672e
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmaf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
index 444d6ed654b7..bfddd58148eb 100644
--- a/pkgs/development/libraries/libvmaf/default.nix
+++ b/pkgs/development/libraries/libvmaf/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256="13ajbcidngjvgl0rr7l0mb43h651p5pqj3d1linrfk9c222b9fs3";
   };
 
-  buildInputs = [ autoconf automake intltool libtool pkgconfig ];
+  nativeBuildInputs = [ autoconf automake intltool libtool pkgconfig ];
   doCheck = true;
 
   installPhase = ''
