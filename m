From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keep-sorted: 0.11.1 -> 0.12.0
Date: Sun, 27 Dec 2026 21:03:22 +0000
Message-ID: <608216.patch.c6a346fed55f@nixpkgs.nixlore.dev>
In-Reply-To: <608216@nixpkgs.nixlore.dev>
References: <608216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608216/commits/c6a346fed55fb7599ceb6fdd501bc05edb6755ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keep-sorted/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
index df3c0994e737..8b950ba9d63b 100644
--- a/pkgs/by-name/ke/keep-sorted/package.nix
+++ b/pkgs/by-name/ke/keep-sorted/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "keep-sorted";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "keep-sorted";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QDKV8LIlkQkJY0MEXH1+FTxXekeMf91htHr3QPHcfXA=";
+    hash = "sha256-SalxUk0+DbU+XIiENtSxUZhyN9Qgrgk09Y0aeCzt8qs=";
   };
 
   vendorHash = "sha256-yocIoS0MknQt7Zz347W9bv63L1xaPBgkZOcpf0lhXBg=";
