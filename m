From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easytier: 2.7.1 -> 2.7.2
Date: Thu, 31 Dec 2026 00:31:43 +0000
Message-ID: <609638.patch.25faaf88f2f1@nixpkgs.nixlore.dev>
In-Reply-To: <609638@nixpkgs.nixlore.dev>
References: <609638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609638/commits/25faaf88f2f1785b56293571efd683d18b7c631d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 697aa21464c5..ab161e3602b4 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -21,16 +21,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "easytier";
-  version = "2.7.1";
+  version = "2.7.2";
 
   src = fetchFromGitHub {
     owner = "EasyTier";
     repo = "EasyTier";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dJzOUiun3Gg+lnMMmkEZkYRfwr5N0K2Y6r9aazVngWI=";
+    hash = "sha256-PvOnRJRxBgx+E/YNpZuTKv2khbG1x6Xy0ggqJX/HyRM=";
   };
 
-  cargoHash = "sha256-1GRH5lZjYtdLKJh1Re2ym7F1JJDI9rILYD/djX6p9DY=";
+  cargoHash = "sha256-1gwkoBcSaMkf3DmefQLhg+OnPyVeH99Wb/wdmBIae2I=";
 
   nativeBuildInputs = [
     protobuf
