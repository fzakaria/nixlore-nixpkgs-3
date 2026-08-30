From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bevelbar: 25.08 -> 26.12
Date: Sun, 30 Aug 2026 10:28:04 +0000
Message-ID: <557963.patch.b2a297b03118@nixpkgs.nixlore.dev>
In-Reply-To: <557963@nixpkgs.nixlore.dev>
References: <557963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557963/commits/b2a297b031184d033231e679013161bb3b94964c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevelbar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bevelbar/package.nix b/pkgs/by-name/be/bevelbar/package.nix
index c094c2794fc9..c9462e83c00e 100644
--- a/pkgs/by-name/be/bevelbar/package.nix
+++ b/pkgs/by-name/be/bevelbar/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bevelbar";
-  version = "25.08";
+  version = "26.12";
 
   src = fetchurl {
     url = "https://www.uninformativ.de/git/bevelbar/archives/bevelbar-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-XGnvpPNonMVCaMgSqJIiklBMLam/k4XLHUrgnhxoxNI=";
+    hash = "sha256-l5Oq3DK/iYfB4shgsC14swwWUPfHOSdrd6lTWLpt3tY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
