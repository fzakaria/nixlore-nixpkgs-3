From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.aws-neuronx: 2.31.8.0 -> 2.32.27.0
Date: Thu, 10 Dec 2026 08:37:55 +0000
Message-ID: <600235.patch.a2aab21f6e15@nixpkgs.nixlore.dev>
In-Reply-To: <600235@nixpkgs.nixlore.dev>
References: <600235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600235/commits/a2aab21f6e15bcbb50164e2c713f1b707cd15639
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/aws-neuronx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
index 50627d1fb11e..740f6f1debf4 100644
--- a/pkgs/os-specific/linux/aws-neuronx/default.nix
+++ b/pkgs/os-specific/linux/aws-neuronx/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-neuronx";
-  version = "2.31.8.0";
+  version = "2.32.27.0";
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws-neuron";
     repo = "aws-neuron-driver";
     tag = finalAttrs.version;
-    hash = "sha256-GZzaL4jma/UwDbMmx+3yEMpRivXcXvZiAT+PI9DxovM=";
+    hash = "sha256-V5P/WmiPdFjYXfuoWTv/ETVAsJtbHvk8ePhptP4KYgk=";
   };
 
   hardeningDisable = [ "pic" ];
