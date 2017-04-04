From: "Dmitry Marakasov" <amdmi3@amdmi3.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix schema, maintainers are usually an array
Date: Tue, 04 Apr 2017 15:37:49 +0000
Message-ID: <24629.patch.ac6ed1ee28e1@nixpkgs.nixlore.dev>
In-Reply-To: <24629@nixpkgs.nixlore.dev>
References: <24629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24629/commits/ac6ed1ee28e12fbe3ce1888fac96906582c92975
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/flam3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/flam3/default.nix b/pkgs/tools/graphics/flam3/default.nix
index f4e0faffb0e1..e3c9cbf2e69f 100644
--- a/pkgs/tools/graphics/flam3/default.nix
+++ b/pkgs/tools/graphics/flam3/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Cosmic recursive fractal flames";
     homepage = http://flam3.com/;
-    maintainers = maintainers.nand0p;
+    maintainers = [ maintainers.nand0p ];
     platforms = platforms.linux;
     license = licenses.cc-by-nc-sa-20;
   };
