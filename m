From: "Cedric Cellier" <rixed@happyleptic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junkie: fix src sha256
Date: Sat, 16 Mar 2019 02:24:50 +0000
Message-ID: <57737.patch.e1fb3b5d3ed3@nixpkgs.nixlore.dev>
In-Reply-To: <57737@nixpkgs.nixlore.dev>
References: <57737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57737/commits/e1fb3b5d3ed3e67a17df209a82c74d43bb3336fe
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea how ever built. TIL about nix-prefetch-url.
---
 pkgs/tools/networking/junkie/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/junkie/default.nix b/pkgs/tools/networking/junkie/default.nix
index 68b1b158524a..29fe71c9365a 100644
--- a/pkgs/tools/networking/junkie/default.nix
+++ b/pkgs/tools/networking/junkie/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "rixed";
     repo = "junkie";
     rev = "v${version}";
-    sha256 = "c9b57bd6e06d4f90e6a88b775f33fa00f66313ba0f663df70198eddf1d4be298";
+    sha256 = "0kfdjgch667gfb3qpiadd2dj3fxc7r19nr620gffb1ahca02wq31";
   };
   buildInputs = [ libpcap guile openssl ];
   nativeBuildInputs = [ pkgconfig ];
