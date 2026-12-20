From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract5: 5.5.5 -> 5.5.6
Date: Sun, 20 Dec 2026 15:23:38 +0000
Message-ID: <605088.patch.c03287fe584d@nixpkgs.nixlore.dev>
In-Reply-To: <605088@nixpkgs.nixlore.dev>
References: <605088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605088/commits/c03287fe584d2238ab8d45d3b31756f48a8c0788
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/tesseract5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index 30bc221c40a2..4c1255861277 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tesseract";
-  version = "5.5.5";
+  version = "5.5.6";
 
   src = fetchFromGitHub {
     owner = "tesseract-ocr";
     repo = "tesseract";
     rev = finalAttrs.version;
-    sha256 = "sha256-eK+BDUcwEay7Irev35Byl3YdDuGoYbyRHTe3hulT0H8=";
+    sha256 = "sha256-jMbzRfkkPXosa1uw4HPhEIpJ8MG/BB/lGYtrDwwdpPs=";
   };
 
   enableParallelBuilding = true;
