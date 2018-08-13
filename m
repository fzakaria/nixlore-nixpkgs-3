From: "jpathy" <15735913+jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Fix python3 -> python
Date: Mon, 13 Aug 2018 06:11:00 +0000
Message-ID: <44970.patch.7665ddd4a467@nixpkgs.nixlore.dev>
In-Reply-To: <44970@nixpkgs.nixlore.dev>
References: <44970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44970/commits/7665ddd4a4678e288d4cb4d21e294a732e390ce6
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nextpnr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index d972a2b45334..dab99abaf173 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     sha256 = "1f98mkailn75gz5fvhjhnyr0gwa0r8mm3f2sbvgl0yvys8qi08wr";
   };
 
-  nativeBuildInputs = [ cmake python3Packages.python3 qt5.qttools ];
+  nativeBuildInputs = [ cmake python3Packages.python qt5.qttools ];
   buildInputs = [
     python3Packages.boost
     qt5.qtbase
