From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudquery: 6.51.1 -> 6.52.0
Date: Fri, 18 Dec 2026 11:51:16 +0000
Message-ID: <604181.patch.c1c4f54e2085@nixpkgs.nixlore.dev>
In-Reply-To: <604181@nixpkgs.nixlore.dev>
References: <604181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604181/commits/c1c4f54e2085a1291e60a9e474c468a7a2a1c23f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index b02370aea56a..7aef453c687e 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -85,19 +85,19 @@ lib.makeOverridable (
   finalAttrs:
   buildGoModule (cliAttrs: {
     pname = "cloudquery";
-    version = "6.51.1";
+    version = "6.52.0";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "cloudquery";
       repo = "cloudquery";
       tag = "v${cliAttrs.version}";
-      hash = "sha256-7I2A3JngSRPmzgaQallrSfxti1jvF5rs2hhSKPeg+f0=";
+      hash = "sha256-kBPpIsjXlHbyw+yeTUeCwpOOXMpCn598ccSRaffGoU4=";
     };
 
     modRoot = "cli";
 
-    vendorHash = "sha256-UhQh0y/a9ZcAZGJHuLTpxArVf5rX1WUsyagKLYBPQ8U=";
+    vendorHash = "sha256-tLNsnCS0Fo8pFXFPLcEMCvF2d03+mdXDH8PDcEtEAvM=";
 
     subPackages = [
       "."
