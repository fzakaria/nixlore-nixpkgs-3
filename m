From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flix: 0.81.0 -> 0.82.0
Date: Thu, 17 Dec 2026 07:25:20 +0000
Message-ID: <603535.patch.7283de8fb022@nixpkgs.nixlore.dev>
In-Reply-To: <603535@nixpkgs.nixlore.dev>
References: <603535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603535/commits/7283de8fb022c584df7033dc2ff7c88ee4b6cbe1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flix/package.nix b/pkgs/by-name/fl/flix/package.nix
index 311685214c45..f5c36bf49c79 100644
--- a/pkgs/by-name/fl/flix/package.nix
+++ b/pkgs/by-name/fl/flix/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "flix";
-  version = "0.81.0";
+  version = "0.82.0";
 
   src = fetchurl {
     url = "https://github.com/flix/flix/releases/download/v${version}/flix.jar";
-    sha256 = "sha256-itwg1g4qYieqFneCRIAy6xeoe1WRr3pAwY8yiXMsm3Q=";
+    sha256 = "sha256-/wxgtONfeD96kyM3pSDJKahE667YnoPkzx+Ti5qU8t8=";
   };
 
   dontUnpack = true;
