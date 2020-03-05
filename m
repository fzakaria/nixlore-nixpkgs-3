From: "Jeff Labonte" <jeff.labonte12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brave: 1.4.95 -> 1.4.96
Date: Thu, 05 Mar 2020 02:30:57 +0000
Message-ID: <81789.patch.edbe45622360@nixpkgs.nixlore.dev>
In-Reply-To: <81789@nixpkgs.nixlore.dev>
References: <81789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81789/commits/edbe456223608252d6f2ea213ddf1a14f2c7bb6f
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update brave from the version 1.4.95 to 1.4.96.

(cherry picked from commit 3f6d356654db6641895d274b1fdac8a15c452c06)
Reason: Keep the browser to the latest stable version
---
 pkgs/applications/networking/browsers/brave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 63d56a48038c..cf3750addf85 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -82,11 +82,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "brave";
-  version = "1.4.95";
+  version = "1.4.96";
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    sha256 = "1a7rk4r7phlf1y3ap3942z5sfvb6i4qglvq06qqhz49wq1wbgvq1";
+    sha256 = "12fdef417180d295170dd61ff0586e568a0c6475fabc0b3d003921ec924a84fc";
   };
 
   dontConfigure = true;
