From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yquake2: 8.80 -> 8.81
Date: Fri, 01 Jan 2027 09:38:14 +0000
Message-ID: <610091.patch.10a108e7f8a5@nixpkgs.nixlore.dev>
In-Reply-To: <610091@nixpkgs.nixlore.dev>
References: <610091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610091/commits/10a108e7f8a505c673977b370174765364118fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yquake2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2/package.nix b/pkgs/by-name/yq/yquake2/package.nix
index bbf28e4043fd..7bee21495b3d 100644
--- a/pkgs/by-name/yq/yquake2/package.nix
+++ b/pkgs/by-name/yq/yquake2/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yquake2";
-  version = "8.80";
+  version = "8.81";
 
   src = fetchFromGitHub {
     owner = "yquake2";
     repo = "yquake2";
     rev = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-/00P7Y0PiOMOuH4XNJuBhtfwCvrWlWrflbn/EPxXKHs=";
+    sha256 = "sha256-oY6pO8K+USEAXVOF2faQxs7ux3vwv/lH1+2N6i0CEQw=";
   };
 
   postPatch = ''
