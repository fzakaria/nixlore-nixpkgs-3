From: "nek0" <nek0@chelnok.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] fix hash
Date: Thu, 27 Sep 2018 22:46:15 +0000
Message-ID: <47442.patch.6ba1ef4a3182@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442/commits/6ba1ef4a318224569d23265d6e35982a0e26f637
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gmic_krita_qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/gmic_krita_qt/default.nix b/pkgs/tools/graphics/gmic_krita_qt/default.nix
index 899cac504780..8b75f2e5713d 100644
--- a/pkgs/tools/graphics/gmic_krita_qt/default.nix
+++ b/pkgs/tools/graphics/gmic_krita_qt/default.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
     owner = "dtschump";
     repo = "gmic";
     rev = "v.${version}";
-    sha256 = "0f69r460lyfb021m7bs8s4rxa3png51cbp1izywsy3sprjd1s57p";
+    sha256 = "1yg9ri3n07drv8gz4x0mn39ryi801ibl26jaza47m19ma893m8fi";
   };
 
   gmic_qt = fetchFromGitHub {
