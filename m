From: "Jakub" <kubamik222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bootimage: 0.10.3 -> 0.10.5
Date: Tue, 15 Dec 2026 22:56:54 +0000
Message-ID: <602987.patch.4f3517b3d451@nixpkgs.nixlore.dev>
In-Reply-To: <602987@nixpkgs.nixlore.dev>
References: <602987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602987/commits/4f3517b3d451bac5fbec796d69cf7fd01c4163fc
X-GitHub-Login: kubamik2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bootimage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bootimage/package.nix b/pkgs/by-name/ca/cargo-bootimage/package.nix
index 56610bbf1482..a397fc257246 100644
--- a/pkgs/by-name/ca/cargo-bootimage/package.nix
+++ b/pkgs/by-name/ca/cargo-bootimage/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootimage";
-  version = "0.10.3";
+  version = "0.10.5";
 
   src = fetchFromGitHub {
     owner = "rust-osdev";
     repo = "bootimage";
     rev = "v${finalAttrs.version}";
-    sha256 = "12p18mk3l473is3ydv3zmn6s7ck8wgjwavllimcpja3yjilxm3zg";
+    sha256 = "sha256-Q/9T+6JZPfPV3DvMqNkFHow6gBpbk3HQcbfuTaAxwHo=";
   };
 
-  cargoHash = "sha256-CkFJHW7yrIJi/KMGJgyhnLTMkrxnDwO3X4M1aml9cuM=";
+  cargoHash = "sha256-UylacTDWZVkoyAA7fDsX1v+8TMnynIIfE3v+vxDXxyY=";
 
   meta = {
     description = "Creates a bootable disk image from a Rust OS kernel";
