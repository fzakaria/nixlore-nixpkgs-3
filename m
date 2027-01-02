From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm-cli: 0.56.0 -> 0.57.0
Date: Sat, 02 Jan 2027 08:08:59 +0000
Message-ID: <610482.patch.dde798c16c6d@nixpkgs.nixlore.dev>
In-Reply-To: <610482@nixpkgs.nixlore.dev>
References: <610482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610482/commits/dde798c16c6d3df8aaaa08ae14692a12c8332f89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index b6ab70fe023e..9c0697d0548d 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "ocm-cli";
-  version = "0.56.0";
+  version = "0.57.0";
 
   src = fetchFromGitHub {
     owner = "open-component-model";
     repo = "ocm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7/ATxD7K4+iHwlh1xRvyQbGljJbXauc9Mec2UVV3BLY=";
+    hash = "sha256-mYvEBbvxtygwcHkZEQlbSvhtAWRB5Drtm0XPMCcuVZo=";
   };
 
-  vendorHash = "sha256-nTIB/j45M7JfznGb1chHEucYbA7qFtNyBFNATTy5McQ=";
+  vendorHash = "sha256-HQYBljKJrpkil6QmHaPRf0wpAU106xBNy4dktF4csGk=";
 
   subPackages = [
     "cmds/ocm"
