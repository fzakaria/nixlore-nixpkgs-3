From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract: 3.05.00 -> 3.05.01
Date: Wed, 10 Jan 2018 15:31:52 +0000
Message-ID: <33705.patch.aa53ba16936b@nixpkgs.nixlore.dev>
In-Reply-To: <33705@nixpkgs.nixlore.dev>
References: <33705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33705/commits/aa53ba16936ba26eedbd519cd3be1105ea822d21
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
index eb9a63838612..b015ad0221c9 100644
--- a/pkgs/applications/graphics/tesseract/default.nix
+++ b/pkgs/applications/graphics/tesseract/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   name = "tesseract-${version}";
-  version = "3.05.00";
+  version = "3.05.01";
 
   src = fetchFromGitHub {
     owner = "tesseract-ocr";
     repo = "tesseract";
     rev = version;
-    sha256 = "11wrpcfl118wxsv2c3w2scznwb48c4547qml42s2bpdz079g8y30";
+    sha256 = "1rkr4y4q80kw8iaj5ihwv576f4lp9iixp5bshi8jfh1yi1qmnnn5";
   };
 
   tessdata = fetchFromGitHub {
