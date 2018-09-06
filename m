From: "Henry" <hcmensch@umich.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Bump to latest stable release (0.44.0)
Date: Thu, 06 Sep 2018 13:56:02 +0000
Message-ID: <46153.patch.dc9a354cbb57@nixpkgs.nixlore.dev>
In-Reply-To: <46153@nixpkgs.nixlore.dev>
References: <46153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46153/commits/dc9a354cbb577f957ec346531b062f5fcacc0ec2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index 4d01feaccc0d..fe8dadfe73d0 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -11,14 +11,14 @@ let
     };
   });
 in stdenv.mkDerivation rec {
-  version = "0.43.0";
+  version = "0.44.0";
   name = "openmw-${version}";
 
   src = fetchFromGitHub {
     owner = "OpenMW";
     repo = "openmw";
-    rev = name;
-    sha256 = "1nybxwp77qswjayf0g9xayp4x1xxq799681rhjlggch127r07ifi";
+    rev = "ef85b1393aeaec905f6310abca29b4e0f42db901";
+    sha256 = "0rxkw0bzag7qffifg28dyyga47aaaf5ziiccpv7p8yax1wglvymh";
   };
 
   enableParallelBuilding = true;
