From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/tools/misc/memtest86/default.nix
Date: Sun, 05 May 2019 07:11:53 +0000
Message-ID: <60967.patch.e01e13a5477b@nixpkgs.nixlore.dev>
In-Reply-To: <60967@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967/commits/e01e13a5477b7efb503ac5eb26e3cc2bde1375b9
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: cdepillabout <cdep.illabout@gmail.com>
---
 pkgs/tools/misc/memtest86/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/memtest86/default.nix b/pkgs/tools/misc/memtest86/default.nix
index 4e63f582e3c1..49087194278a 100644
--- a/pkgs/tools/misc/memtest86/default.nix
+++ b/pkgs/tools/misc/memtest86/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = http://memtest86.com/;
-    downloadPage = https://www.memtest86.com/download.htm;
+    downloadPage = "https://www.memtest86.com/download.htm";
     description = "A tool to detect memory errors, to be run from a bootloader";
     # The Memtest86 License for the Free Edition states,
     # "MemTest86 Free Edition is free to download with no restrictions on usage".
