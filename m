From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lakectl: 1.88.0 -> 1.89.0
Date: Tue, 22 Dec 2026 06:25:03 +0000
Message-ID: <605870.patch.f55b022ddb4d@nixpkgs.nixlore.dev>
In-Reply-To: <605870@nixpkgs.nixlore.dev>
References: <605870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605870/commits/f55b022ddb4dcae0898c3a6bb112b5d500af6a32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lakectl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lakectl/package.nix b/pkgs/by-name/la/lakectl/package.nix
index ea66ab02b447..428f2776946c 100644
--- a/pkgs/by-name/la/lakectl/package.nix
+++ b/pkgs/by-name/la/lakectl/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "lakectl";
-  version = "1.88.0";
+  version = "1.89.0";
 
   src = fetchFromGitHub {
     owner = "treeverse";
     repo = "lakeFS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QB52EKQyyRrL2oPh7KH5E+GiFvLgULSOZ8lgYvGRXyc=";
+    hash = "sha256-89adANP7C6OnvTUD5kJUy1PsF1o3xS11Q9PeLXdGR2Y=";
   };
 
   subPackages = [ "cmd/lakectl" ];
   proxyVendor = true;
-  vendorHash = "sha256-onaErYy7TrHmVPbN7TzntS7UZD1HSylHOAWjrf9B2UI=";
+  vendorHash = "sha256-0O/qynVfUvLZAyRrTnr2E4BUECKlWfsDN1d31/MfgEY=";
 
   ldflags = [
     "-s"
