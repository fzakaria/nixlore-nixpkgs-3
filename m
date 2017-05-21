From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lambda-mod-zsh-theme: 2017-04-05 -> 2017-05-21
Date: Sun, 21 May 2017 12:15:51 +0000
Message-ID: <25962.patch.de8a30b9e75e@nixpkgs.nixlore.dev>
In-Reply-To: <25962@nixpkgs.nixlore.dev>
References: <25962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25962/commits/de8a30b9e75e2443fc573382cd44370e7f46dc77
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/lambda-mod-zsh-theme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/lambda-mod-zsh-theme/default.nix b/pkgs/shells/lambda-mod-zsh-theme/default.nix
index ef8495f2505c..b1b17bef29da 100644
--- a/pkgs/shells/lambda-mod-zsh-theme/default.nix
+++ b/pkgs/shells/lambda-mod-zsh-theme/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  name = "lambda-mod-zsh-theme-unstable-2017-04-05";
+  name = "lambda-mod-zsh-theme-unstable-2017-05-21";
 
   src = fetchFromGitHub {
     owner = "halfo";
     repo = "lambda-mod-zsh-theme";
-    sha256 = "01c77s6fagycin6cpssif56ysbqaa8kiafjn9av12cacakldl84j";
-    rev = "c6445c79cbc73b85cc18871c216fb28ddc8b3d96";
+    sha256 = "1410ryc22i20na5ypa1q6f106lkjj8n1qfjmb77q4rspi0ydaiy4";
+    rev = "6fa277361ec2c84e612b5b6d876797ebe72102a5";
   };
 
   buildPhases = [ "unpackPhase" "installPhase" ];
