From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract5: 5.5.4 -> 5.5.5
Date: Tue, 15 Dec 2026 00:09:55 +0000
Message-ID: <602579.patch.0d7fc7426084@nixpkgs.nixlore.dev>
In-Reply-To: <602579@nixpkgs.nixlore.dev>
References: <602579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602579/commits/0d7fc7426084effd89a24e45c5bb8b3916b5446b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30372d44a5cbfa1d9576f13d45ff4c37d890edaa)
---
 pkgs/applications/graphics/tesseract/tesseract5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index 54006c1d55b3..30bc221c40a2 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tesseract";
-  version = "5.5.4";
+  version = "5.5.5";
 
   src = fetchFromGitHub {
     owner = "tesseract-ocr";
     repo = "tesseract";
     rev = finalAttrs.version;
-    sha256 = "sha256-ZeQD4jipvKiiqgG3p9KWjl1QbTP0IEv8VMU1jVtBwA8=";
+    sha256 = "sha256-eK+BDUcwEay7Irev35Byl3YdDuGoYbyRHTe3hulT0H8=";
   };
 
   enableParallelBuilding = true;
