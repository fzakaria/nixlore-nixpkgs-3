From: "Pierre Radermecker" <pradermecker@cirb.brussels>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-swagger2: don't haddock to fix haddock build error
Date: Thu, 02 Feb 2017 12:27:41 +0000
Message-ID: <22367.patch.f08bbb90c0e5@nixpkgs.nixlore.dev>
In-Reply-To: <22367@nixpkgs.nixlore.dev>
References: <22367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22367/commits/f08bbb90c0e55a7e36751d0d139fd16bd47af58f
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0266cbe5a37a..37d3373103a4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -162,6 +162,7 @@ self: super: {
   shakespeare-js = dontHaddock super.shakespeare-js;
   shakespeare-text = dontHaddock super.shakespeare-text;
   swagger = dontHaddock super.swagger;  # http://hydra.cryp.to/build/2035868/nixlog/1/raw
+  swagger2 = dontHaddock super.swagger2;
   wai-test = dontHaddock super.wai-test;
   zlib-conduit = dontHaddock super.zlib-conduit;
 
