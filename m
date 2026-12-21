From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snphost: 0.9.0 -> 0.10.0
Date: Mon, 21 Dec 2026 21:53:37 +0000
Message-ID: <605733.patch.0477c9e35ef9@nixpkgs.nixlore.dev>
In-Reply-To: <605733@nixpkgs.nixlore.dev>
References: <605733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605733/commits/0477c9e35ef930bbf90165131eb22c7fbfa2957f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221215337.r_1p2_zqezhnyfcJxKKXW9Zr7L_kSNZ9tZd0J8a0YBs@z>

---
 pkgs/by-name/sn/snphost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snphost/package.nix b/pkgs/by-name/sn/snphost/package.nix
index e960a2c36c2f..7370f222f47a 100644
--- a/pkgs/by-name/sn/snphost/package.nix
+++ b/pkgs/by-name/sn/snphost/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snphost";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "virtee";
     repo = "snphost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OL6zmGO/sW/SAHs0ClAngd+EYN5OpdlrlZhEllAp4Og=";
+    hash = "sha256-5f7+3pRooplb8/ppIekVjLfdHi2uEc2rfRcD7Hj8XcI=";
   };
 
-  cargoHash = "sha256-nM1szrM4aDrWedOtmpWNOorZ6AJIJeL/vXW6sKe3gNw=";
+  cargoHash = "sha256-GpH0DI7yl8R0IX2JYm+tgBbMCcaW8X/EgEhovr3O3QY=";
 
   nativeBuildInputs = [
     asciidoctor
