From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lambda-mod-zsh-theme: eceee68cf46bba9f7f42887c2128b48e8861e31b -> c6445c79cbc73b85cc18871c216fb28ddc8b3d96
Date: Thu, 04 May 2017 05:45:11 +0000
Message-ID: <25492.patch.b1b886a7a37e@nixpkgs.nixlore.dev>
In-Reply-To: <25492@nixpkgs.nixlore.dev>
References: <25492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25492/commits/b1b886a7a37e13a1ee6f58b7b42c948944dece88
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/lambda-mod-zsh-theme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/lambda-mod-zsh-theme/default.nix b/pkgs/shells/lambda-mod-zsh-theme/default.nix
index e53aa28666b6..fec03027bd56 100644
--- a/pkgs/shells/lambda-mod-zsh-theme/default.nix
+++ b/pkgs/shells/lambda-mod-zsh-theme/default.nix
@@ -2,7 +2,7 @@
 
 let
   repo = "lambda-mod-zsh-theme";
-  rev = "eceee68cf46bba9f7f42887c2128b48e8861e31b";
+  rev = "c6445c79cbc73b85cc18871c216fb28ddc8b3d96";
 in stdenv.mkDerivation {
   name = "${repo}-${rev}";
 
@@ -10,7 +10,7 @@ in stdenv.mkDerivation {
     inherit rev repo;
 
     owner = "halfo";
-    sha256 = "1410ryc22i20na5ypa1q6f106lkjj8n1qfjmb77q4rspi0ydaiy4";
+    sha256 = "01c77s6fagycin6cpssif56ysbqaa8kiafjn9av12cacakldl84j";
   };
 
   buildPhases = [ "unpackPhase" "installPhase" ];
