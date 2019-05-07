From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mkclean - fixed syntax error
Date: Tue, 07 May 2019 22:19:09 +0000
Message-ID: <61109.patch.59261529bfe0@nixpkgs.nixlore.dev>
In-Reply-To: <61109@nixpkgs.nixlore.dev>
References: <61109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61109/commits/59261529bfe0b77df9c3e9f9d48652679862b57f
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mkclean/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mkclean/default.nix b/pkgs/applications/video/mkclean/default.nix
index d58bc1e3739c..896ed6821e31 100644
--- a/pkgs/applications/video/mkclean/default.nix
+++ b/pkgs/applications/video/mkclean/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     make -C mkclean
-  '' 
+  '';
 
   installPhase = ''
     mkdir -p $out/{bin,lib}
