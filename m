From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] video-compare: 20261004 -> 20261224
Date: Fri, 18 Dec 2026 18:06:46 +0000
Message-ID: <604333.patch.4ad862ff64f0@nixpkgs.nixlore.dev>
In-Reply-To: <604333@nixpkgs.nixlore.dev>
References: <604333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604333/commits/4ad862ff64f04e580f6571a978a2a1e943fc9fea
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/video-compare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
index 9038cae6057e..ac6304185841 100644
--- a/pkgs/by-name/vi/video-compare/package.nix
+++ b/pkgs/by-name/vi/video-compare/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "video-compare";
-  version = "20261004";
+  version = "20261224";
 
   src = fetchFromGitHub {
     owner = "pixop";
     repo = "video-compare";
     tag = finalAttrs.version;
-    hash = "sha256-WeZDRVNEaa6A+TulOiHa7dQak2WTTNPT8TQPiG+fxQw=";
+    hash = "sha256-Hw9aXxjQ/8ksk5eGQCu3btr8oH7nfFUMjWiAgIsOtPA=";
   };
 
   postPatch = ''
