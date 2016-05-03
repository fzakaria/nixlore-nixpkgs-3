From: "Sebastian Gniazdowski" <sgniazdowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-navigation-tools: 1.4 -> 2.0.7
Date: Tue, 03 May 2016 12:05:06 +0000
Message-ID: <15187.patch.7c0063bf153a@nixpkgs.nixlore.dev>
In-Reply-To: <15187@nixpkgs.nixlore.dev>
References: <15187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15187/commits/7c0063bf153aa18dfb26f7f66c16d2e737aa9b45
X-GitHub-Login: psprint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zsh-navigation-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/zsh-navigation-tools/default.nix b/pkgs/tools/misc/zsh-navigation-tools/default.nix
index 499dccdb19d2..afa29b616e7d 100644
--- a/pkgs/tools/misc/zsh-navigation-tools/default.nix
+++ b/pkgs/tools/misc/zsh-navigation-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "zsh-navigation-tools-${version}";
-  version = "1.4";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "psprint";
     repo = "zsh-navigation-tools";
     rev = "v${version}";
-    sha256 = "1r24mpx57jyn201mdhd793rlhlr5r83n9137aafkgf86282ghr7y";
+    sha256 = "0rfab3maha366dgvcmiqj6049wk5fynns1ygbgy4gnvavx2acvg2";
   };
 
   dontBuild = true;
