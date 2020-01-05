From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] cubical agda: remove unnecessary sourceDirectories
Date: Sun, 05 Jan 2020 19:13:37 +0000
Message-ID: <76994.patch.37b9faa2920e@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/37b9faa2920e8ee55ad71c7708e47e8bb3161249
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 5d727983db98..517eb13b76cf 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -21,8 +21,6 @@ mkDerivation rec {
     make
   '';
 
-  sourceDirectories = [ "." ];
-
   meta = with lib; {
     description =
       "A cubical type theory library for use with the Agda compiler";
