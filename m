From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] transfer-sh: 1.6.1 -> 1.7.0
Date: Thu, 26 Nov 2026 14:40:44 +0000
Message-ID: <593662.patch.c79ad66f4934@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/c79ad66f493485a9d3f65ca9794624924308334d
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144044.ZA8vBut875osxmN8YuFl4y2N1uVhSQXxNswTA33pfiQ@z>

---
 pkgs/by-name/tr/transfer-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/transfer-sh/package.nix b/pkgs/by-name/tr/transfer-sh/package.nix
index 8e99f9ffcd43..4c8b670de1c4 100644
--- a/pkgs/by-name/tr/transfer-sh/package.nix
+++ b/pkgs/by-name/tr/transfer-sh/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "transfer-sh";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "dutchcoders";
     repo = "transfer.sh";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-V8E6RwzxKB6KeGPer5074e7y6XHn3ZD24PQMwTxw5lQ=";
+    hash = "sha256-ktvmzIww9qHVnM85EDN/Z8x6zUzA/yfqI4u63y2rToc=";
   };
 
-  vendorHash = "sha256-C8ZfUIGT9HiQQiJ2hk18uwGaQzNCIKp/Jiz6ePZkgDQ=";
+  vendorHash = "sha256-nYvzJbfd48S/pMT8bxC2V1xTw6barllNEwcihmefyBM=";
 
   passthru = {
     tests = {
