From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nogon: 0.22.0 -> 0.23.0
Date: Sat, 26 Dec 2026 21:12:49 +0000
Message-ID: <607772.patch.8b89cc2489cb@nixpkgs.nixlore.dev>
In-Reply-To: <607772@nixpkgs.nixlore.dev>
References: <607772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607772/commits/8b89cc2489cb2c7761a363ebafdf98c89521eb49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nogon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/nogon/package.nix b/pkgs/by-name/no/nogon/package.nix
index 3529cd57c50b..728e9428eb78 100644
--- a/pkgs/by-name/no/nogon/package.nix
+++ b/pkgs/by-name/no/nogon/package.nix
@@ -13,18 +13,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nogon";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "nogon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tzaB2PmBtxJQlMy/4FV0ZwARmjmtu6VFa8j9pCAxS0s=";
+    hash = "sha256-UpqhGRtNfxVJqfgH1TxeAjNTanqi3drk6ZZdj3UI+Cw=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-BXs1VMZWxoLXvI2hDeiJoJIFwpz2xPCHg7NzegNrJ8o=";
+  vendorHash = "sha256-zzeV0qQAxNtJ2DHh+Oklk/SqhRRvOnzPmfZmm9/N8lM=";
   proxyVendor = true;
 
   nativeBuildInputs = [
@@ -64,7 +64,7 @@ buildGoModule (finalAttrs: {
 
       npmWorkspace = "webui/app";
       npmDepsFetcherVersion = 2;
-      npmDepsHash = "sha256-H15/vZbtJWqswRCLDPKcGJ2mvkek4Umo8V8G0dHaJW8=";
+      npmDepsHash = "sha256-DuAuHtx+qKPb3epzkq+MJMCoOqB6llXmEwW+8mCceEY=";
 
       # vite 8's rolldown pipeline does a dns.lookup('localhost') during `vite build`
       # which fails in darwin's relaxed sandbox without loopback access
