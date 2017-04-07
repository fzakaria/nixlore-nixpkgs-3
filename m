From: "Petr Mikusek" <petr@mikusek.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] advancecomp: fix license
Date: Fri, 07 Apr 2017 18:43:04 +0000
Message-ID: <24721.patch.60f18cf94a02@nixpkgs.nixlore.dev>
In-Reply-To: <24721@nixpkgs.nixlore.dev>
References: <24721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24721/commits/60f18cf94a02a78e4304c9438680cd8d74ce47b5
X-GitHub-Login: xmikus01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/advancecomp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/advancecomp/default.nix b/pkgs/tools/compression/advancecomp/default.nix
index 2f4b56ffcaf9..23acf7446b17 100644
--- a/pkgs/tools/compression/advancecomp/default.nix
+++ b/pkgs/tools/compression/advancecomp/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = ''A set of tools to optimize deflate-compressed files'';
-    license = licenses.gpl2 ;
+    license = licenses.gpl3 ;
     maintainers = [ maintainers.raskin ];
     platforms = platforms.linux;
     homepage = https://github.com/amadvance/advancecomp;
