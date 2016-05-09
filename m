From: "Sebastian Gniazdowski" <sgniazdowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-navigation-tools: 2.0.7 -> 2.1.6
Date: Mon, 09 May 2016 16:12:07 +0000
Message-ID: <15325.patch.b7e99395f4a7@nixpkgs.nixlore.dev>
In-Reply-To: <15325@nixpkgs.nixlore.dev>
References: <15325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15325/commits/b7e99395f4a751e8d7716d81a1817e4027d55599
X-GitHub-Login: psprint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zsh-navigation-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/zsh-navigation-tools/default.nix b/pkgs/tools/misc/zsh-navigation-tools/default.nix
index afa29b616e7d..797b6c74f380 100644
--- a/pkgs/tools/misc/zsh-navigation-tools/default.nix
+++ b/pkgs/tools/misc/zsh-navigation-tools/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "zsh-navigation-tools-${version}";
-  version = "2.0.7";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "psprint";
     repo = "zsh-navigation-tools";
     rev = "v${version}";
-    sha256 = "0rfab3maha366dgvcmiqj6049wk5fynns1ygbgy4gnvavx2acvg2";
+    sha256 = "1q0232hg64walnxcfdb5d1qjfg0pdr1781k7q5rwwm8ka0xalzcd";
   };
 
   dontBuild = true;
