From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keep-sorted: 0.11.0 -> 0.11.1
Date: Tue, 15 Dec 2026 21:35:29 +0000
Message-ID: <602967.patch.1a990fadc6b6@nixpkgs.nixlore.dev>
In-Reply-To: <602967@nixpkgs.nixlore.dev>
References: <602967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602967/commits/1a990fadc6b678b3fb05f4202edd87cab3ea8860
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keep-sorted/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
index e0bd1bd79ee3..df3c0994e737 100644
--- a/pkgs/by-name/ke/keep-sorted/package.nix
+++ b/pkgs/by-name/ke/keep-sorted/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "keep-sorted";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "keep-sorted";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cGT4QAOZrzQ3d4njYWR2DMaj+E8/y9MSpm1jxd/Q3Ro=";
+    hash = "sha256-QDKV8LIlkQkJY0MEXH1+FTxXekeMf91htHr3QPHcfXA=";
   };
 
   vendorHash = "sha256-yocIoS0MknQt7Zz347W9bv63L1xaPBgkZOcpf0lhXBg=";
