From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Fix BSD license ref on mkclean
Date: Tue, 07 May 2019 22:19:12 +0000
Message-ID: <61109.patch.94a258ed00f9@nixpkgs.nixlore.dev>
In-Reply-To: <61109@nixpkgs.nixlore.dev>
References: <61109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61109/commits/94a258ed00f978138222a1754ebd0f37f4f32477
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mkclean/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mkclean/default.nix b/pkgs/applications/video/mkclean/default.nix
index 8dd49f63d8b9..71c1c755512a 100644
--- a/pkgs/applications/video/mkclean/default.nix
+++ b/pkgs/applications/video/mkclean/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "mkclean is a command line tool to clean and optimize Matroska (.mkv / .mka / .mks / .mk3d) and WebM (.webm / .weba) files that have already been muxed.";
     homepage = https://www.matroska.org;
-    license = licenses.bsd;
+    license = licenses.bsdOriginal;
     maintainers = with maintainers; [ chrisaw ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
