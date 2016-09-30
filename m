From: "Andrew Abbott" <mirrexagon@mirrexagon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiled: 0.16.1 -> 0.17.0
Date: Fri, 30 Sep 2016 03:56:24 +0000
Message-ID: <19097.patch.4a371795a687@nixpkgs.nixlore.dev>
In-Reply-To: <19097@nixpkgs.nixlore.dev>
References: <19097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19097/commits/4a371795a687146df94a390b876f645553cf6665
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/tiled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index a128899d24e7..5f2fffa5f508 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -5,12 +5,12 @@ let
 #  qtEnv = with qt5; env "qt-${qtbase.version}" [ qtbase qttools ];
 in stdenv.mkDerivation rec {
   name = "tiled-${version}";
-  version = "0.16.1";
+  version = "0.17.0";
 
   src = fetchurl {
     name = "${name}.tar.gz";
     url = "https://github.com/bjorn/tiled/archive/v${version}.tar.gz";
-    sha256 = "0s1i6yhm1z9ayzjh8cprcc9jvj5m87l9snyqg6w7zlj3q9zn4rn6";
+    sha256 = "0c9gykxmq0sk0yyfdq81g9psd922scqzn5asskjydj84d80f5z7p";
   };
 
   nativeBuildInputs = [ pkgconfig qmakeHook ];
