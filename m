From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: 1.7.0 -> 1.9.0
Date: Tue, 29 Dec 2026 16:52:16 +0000
Message-ID: <609010.patch.da2c4b465bf9@nixpkgs.nixlore.dev>
In-Reply-To: <609010@nixpkgs.nixlore.dev>
References: <609010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609010/commits/da2c4b465bf91657298792f658778c11d4d72726
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index 888cf55a315c..8fdaaf7a7613 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -14,16 +14,16 @@ buildGoLatestModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
-  version = "1.7.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "floatpane";
     repo = "matcha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yVNlaIekx2NQuNn/+mVkv4zu0bWefDASh/m/fDGl05A=";
+    hash = "sha256-ITm4DSd9VUcc4kgRSOuxJcocWzT09HKvFovXhcy23Wg=";
   };
 
-  vendorHash = "sha256-HsMAU8XvAXqnUvr0DZ3rHeughkNZ3G9Td2DpqC9Kxz4=";
+  vendorHash = "sha256-He/+lBUgeyouTIvf9JDBnyD1CIzcF/mzC/gpyA40j8U=";
   proxyVendor = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
