From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confd: 0.9.0 -> 0.11.0
Date: Mon, 26 Feb 2018 02:11:09 +0000
Message-ID: <35603.patch.3df8935c3120@nixpkgs.nixlore.dev>
In-Reply-To: <35603@nixpkgs.nixlore.dev>
References: <35603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35603/commits/3df8935c3120f641fb043d24bf51c6b8825833f7
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 0.11.0 in filename of file in /nix/store/fy2xdlmav7xg0qqb4v8ck8qw0g2krfvv-confd-0.11.0-bin
---
 pkgs/tools/system/confd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/confd/default.nix b/pkgs/tools/system/confd/default.nix
index ebe654d946e3..fb044508c95e 100644
--- a/pkgs/tools/system/confd/default.nix
+++ b/pkgs/tools/system/confd/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "confd-${version}";
-  version = "0.9.0";
+  version = "0.11.0";
   rev = "v${version}";
 
   goPackagePath = "github.com/kelseyhightower/confd";
@@ -12,7 +12,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "kelseyhightower";
     repo = "confd";
-    sha256 = "0rz533575hdcln8ciqaz79wbnga3czj243g7fz8869db6sa7jwlr";
+    sha256 = "0l8z688xs89bar4bifjxis4pa9z8c23z70bczw7y30nclp7m46z2";
   };
 
   goDeps = ./deps.nix;
