From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Quoted URL to address suggestion
Date: Tue, 07 May 2019 22:19:13 +0000
Message-ID: <61109.patch.bcf52861a17a@nixpkgs.nixlore.dev>
In-Reply-To: <61109@nixpkgs.nixlore.dev>
References: <61109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61109/commits/bcf52861a17a2a3730ade5ace770022786666889
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mkclean/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mkclean/default.nix b/pkgs/applications/video/mkclean/default.nix
index 71c1c755512a..4a3cbc81b35e 100644
--- a/pkgs/applications/video/mkclean/default.nix
+++ b/pkgs/applications/video/mkclean/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "mkclean is a command line tool to clean and optimize Matroska (.mkv / .mka / .mks / .mk3d) and WebM (.webm / .weba) files that have already been muxed.";
-    homepage = https://www.matroska.org;
+    homepage = "https://www.matroska.org";
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ chrisaw ];
     platforms = [ "i686-linux" "x86_64-linux" ];
