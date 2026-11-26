From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipePackages.steampipe-plugin-aws: 1.35.0 -> 1.38.2
Date: Thu, 26 Nov 2026 19:46:35 +0000
Message-ID: <593790.patch.46811df4a6cd@nixpkgs.nixlore.dev>
In-Reply-To: <593790@nixpkgs.nixlore.dev>
References: <593790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593790/commits/46811df4a6cd9554920b9dfb4cf89504694958a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steampipe-packages/steampipe-plugin-aws/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
index 08e154964d75..11cba7ee6b54 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "steampipe-plugin-aws";
-  version = "1.35.0";
+  version = "1.38.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "turbot";
     repo = "steampipe-plugin-aws";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L0VzkFSCj4zpMRxII6v8sQWFPT8PjTPMLtlI5mBL16M=";
+    hash = "sha256-EneS2w4c5QZXd71LoD9i1OmnaK3LKNPK48qNVS+2mMw=";
   };
 
-  vendorHash = "sha256-UcaGfgrEl6TQph5VEK1dq4vl/jftgPK4KpDXP83b0ck=";
+  vendorHash = "sha256-EAhCICvEtOrI9r1LRiwehV4RRBibbRhAA+luUrkRZFk=";
 
   ldflags = [
     "-s"
