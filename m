From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] video-compare: 20261004 -> 20261123
Date: Fri, 18 Dec 2026 18:06:46 +0000
Message-ID: <604333.patch.6f1c3a2e6af5@nixpkgs.nixlore.dev>
In-Reply-To: <604333@nixpkgs.nixlore.dev>
References: <604333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604333/commits/6f1c3a2e6af51b092e8d9f76660e0927b3f55901
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/video-compare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
index 9038cae6057e..1958c67bb5bd 100644
--- a/pkgs/by-name/vi/video-compare/package.nix
+++ b/pkgs/by-name/vi/video-compare/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "video-compare";
-  version = "20261004";
+  version = "20261123";
 
   src = fetchFromGitHub {
     owner = "pixop";
     repo = "video-compare";
     tag = finalAttrs.version;
-    hash = "sha256-WeZDRVNEaa6A+TulOiHa7dQak2WTTNPT8TQPiG+fxQw=";
+    hash = "sha256-v0VH1sVvesVQ27UsB4JcUAc6zmRrfoKL6FOJFw1RW0I=";
   };
 
   postPatch = ''
