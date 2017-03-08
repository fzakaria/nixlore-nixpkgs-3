From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skim: 1.4.27 -> 1.4.28
Date: Wed, 08 Mar 2017 10:32:42 +0000
Message-ID: <23630.patch.9c3f661ec574@nixpkgs.nixlore.dev>
In-Reply-To: <23630@nixpkgs.nixlore.dev>
References: <23630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23630/commits/9c3f661ec5744b65498f4b5ca5911dd4428c13de
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/skim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/skim/default.nix b/pkgs/applications/misc/skim/default.nix
index 6341dd119063..a3d484440754 100644
--- a/pkgs/applications/misc/skim/default.nix
+++ b/pkgs/applications/misc/skim/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "skim-${version}";
-  version = "1.4.27";
+  version = "1.4.28";
 
   src = fetchurl {
     url = "https://downloads.sourceforge.net/skim-app/Skim/Skim-${version}/Skim-${version}.dmg";
-    sha256 = "173q24mvir14lqk6w2ixw66a5vj2ljcc4szaqdxfwna005vhbkm3";
+    sha256 = "1ip54gyd6aizmgvmhdclhfs0sr42kskhl4ivky4xyp9gq89p4fzw";
   };
 
   buildInputs = [ undmg ];
