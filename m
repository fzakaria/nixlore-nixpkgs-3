From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lz4: 1.8.3 -> 1.9.0
Date: Thu, 18 Apr 2019 03:29:14 +0000
Message-ID: <59812.patch.48cda01934a6@nixpkgs.nixlore.dev>
In-Reply-To: <59812@nixpkgs.nixlore.dev>
References: <59812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59812/commits/48cda01934a6463a1d6e366d51209f8362949a2a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lz4/lz4/releases/tag/v1.9.0
---
 pkgs/tools/compression/lz4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 41ed46794a02..1a89bde05599 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -4,10 +4,10 @@
 
 stdenv.mkDerivation rec {
   name = "lz4-${version}";
-  version = "1.8.3";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
-    sha256 = "0lq00yi7alr9aip6dw0flykzi8yv7z43aay177n86spn9qms7s3g";
+    sha256 = "1im25h77dzllcdy7x5q49rsnfggm4hzjdgjwvn3xccdjbbjz93h4";
     rev = "v${version}";
     repo = "lz4";
     owner = "lz4";
