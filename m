From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivpn-service: 3.16.1 -> 3.17.1
Date: Tue, 22 Dec 2026 19:40:08 +0000
Message-ID: <606090.patch.0eaca8753705@nixpkgs.nixlore.dev>
In-Reply-To: <606090@nixpkgs.nixlore.dev>
References: <606090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606090/commits/0eaca87537059a3129afe48136816f4f9f4b992c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 3e1d381b3119..bf1ae10ff8e9 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -17,7 +17,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn-service";
-  version = "3.16.1";
+  version = "3.17.1";
 
   buildInputs = [
     wirelesstools
@@ -29,14 +29,14 @@ buildGoModule (finalAttrs: {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sbi4B9gNzgipsqgTxbPrZRNjB5ulwp0gmCwjYyyYj6o=";
+    hash = "sha256-XwSwh2sKs23PKP4FNkakS4DU5Ik3gp2rBXGgHJhqaRo=";
   };
 
   __structuredAttrs = true;
 
   modRoot = "daemon";
   subPackages = [ "." ];
-  vendorHash = "sha256-tygPc2hyKfiA3mTOlQMi97Zd/Ka1AtYbZqYOTmHZISA=";
+  vendorHash = "sha256-gzv5ZE/GCUK4cCV2r33pN4PTnAeu1secU4vbadI9oiY=";
 
   proxyVendor = true; # .c file
 
