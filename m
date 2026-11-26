From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] flix: 0.80.0 -> 0.81.0
Date: Thu, 26 Nov 2026 14:40:40 +0000
Message-ID: <593662.patch.cd8d2f329b76@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/cd8d2f329b76050dc363316729e104e0142a86fd
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144040.FP9HABrkPfVMNQbsYi9k6q_QY3N0NMT-iZ8rYxCEiVY@z>

---
 pkgs/by-name/fl/flix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flix/package.nix b/pkgs/by-name/fl/flix/package.nix
index f38ab9deba0f..311685214c45 100644
--- a/pkgs/by-name/fl/flix/package.nix
+++ b/pkgs/by-name/fl/flix/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "flix";
-  version = "0.80.0";
+  version = "0.81.0";
 
   src = fetchurl {
     url = "https://github.com/flix/flix/releases/download/v${version}/flix.jar";
-    sha256 = "sha256-Dp3sHpMHGtpeq6Lhh0mfCIC1dOfk72KTfW8xxmHB/aA=";
+    sha256 = "sha256-itwg1g4qYieqFneCRIAy6xeoe1WRr3pAwY8yiXMsm3Q=";
   };
 
   dontUnpack = true;
