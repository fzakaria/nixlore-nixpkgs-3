From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lakefs: 1.88.0 -> 1.89.1
Date: Thu, 24 Dec 2026 12:21:29 +0000
Message-ID: <606888.patch.b0642dd308c1@nixpkgs.nixlore.dev>
In-Reply-To: <606888@nixpkgs.nixlore.dev>
References: <606888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606888/commits/b0642dd308c1c2bfdab4326734a16fb8ccba1fd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224122129.muIRTHZJbxTXuojZpjjs_V7wUmbHMGt88t0xRi1mJMQ@z>

---
 pkgs/by-name/la/lakefs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lakefs/package.nix b/pkgs/by-name/la/lakefs/package.nix
index ab7c59ac6019..4abf475fbea7 100644
--- a/pkgs/by-name/la/lakefs/package.nix
+++ b/pkgs/by-name/la/lakefs/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "lakefs";
-  version = "1.88.0";
+  version = "1.89.1";
 
   src = fetchFromGitHub {
     owner = "treeverse";
     repo = "lakeFS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QB52EKQyyRrL2oPh7KH5E+GiFvLgULSOZ8lgYvGRXyc=";
+    hash = "sha256-0nnx8D03qDaa5vnfGa3SzDgnXx9FcrVTiE6kS96VxwU=";
   };
 
   webui = buildNpmPackage {
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/lakefs" ];
   proxyVendor = true;
-  vendorHash = "sha256-onaErYy7TrHmVPbN7TzntS7UZD1HSylHOAWjrf9B2UI=";
+  vendorHash = "sha256-0O/qynVfUvLZAyRrTnr2E4BUECKlWfsDN1d31/MfgEY=";
 
   ldflags = [
     "-s"
