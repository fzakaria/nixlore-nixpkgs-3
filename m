From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttylog: 0.29 -> 0.31
Date: Wed, 28 Feb 2018 04:20:28 +0000
Message-ID: <36069.patch.0c30f6a3b6c1@nixpkgs.nixlore.dev>
In-Reply-To: <36069@nixpkgs.nixlore.dev>
References: <36069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36069/commits/0c30f6a3b6c1be77155e52ce335442f39a108960
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog -h` got 0 exit code
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog --help` got 0 exit code
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog help` got 0 exit code
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog -V` and found version 0.31
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog -v` and found version 0.31
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog --version` and found version 0.31
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog version` and found version 0.31
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog -h` and found version 0.31
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog --help` and found version 0.31
- ran `/nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31/bin/ttylog help` and found version 0.31
- found 0.31 with grep in /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31
- found 0.31 in filename of file in /nix/store/fip4dfisnx3d9wg45s8bqip4rdnica0j-ttylog-0.31

cc "@wkennington"
---
 pkgs/tools/misc/ttylog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ttylog/default.nix b/pkgs/tools/misc/ttylog/default.nix
index fa45b0f8bd26..3baafa29677b 100644
--- a/pkgs/tools/misc/ttylog/default.nix
+++ b/pkgs/tools/misc/ttylog/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "ttylog-${version}";
-  version = "0.29";
+  version = "0.31";
 
   src = fetchFromGitHub {
     owner = "rocasa";
     repo = "ttylog";
     rev = version;
-    sha256 = "035i9slmdgds5azwxqwp6skxykvaq3mq4jckvm49fng8jq09z7zr";
+    sha256 = "0c746bpjpa77vsr88fxk8h1803p5np1di1mpjf4jy5bv5x3zwm07";
   };
 
   nativeBuildInputs = [ cmake ];
