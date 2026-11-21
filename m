From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] temporal-cli: 1.10.1 -> 1.10.4
Date: Sat, 21 Nov 2026 12:32:00 +0000
Message-ID: <591265.patch.393a3e728608@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/393a3e7286082643d417012655ee8c1a1561ec52
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
index 474f32891271..71cdc9fe0f6f 100644
--- a/pkgs/by-name/te/temporal-cli/package.nix
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-cli";
-  version = "1.10.1";
+  version = "1.10.4";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ob1F4H9m6uM4+j5TNKJ4a8rkiChtscCGePGuJYXnJ8s=";
+    hash = "sha256-eKZOJ19S/xURZ06zUwcULH1marV9MjbM5RQUPXFYil8=";
   };
 
-  vendorHash = "sha256-ceAy/fQ2v03SOwOtYEiey60NelpYXcBRxesPaMRzzUM=";
+  vendorHash = "sha256-8njGBJoSdkbTY8+DLiAd7rKP98hzBNTwANU1cx0Z2UY=";
 
   __structuredAttrs = true;
 
