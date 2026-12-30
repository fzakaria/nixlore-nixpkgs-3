From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudquery: 6.52.0 -> 6.52.2
Date: Wed, 30 Dec 2026 20:57:20 +0000
Message-ID: <609571.patch.1ab718cf642a@nixpkgs.nixlore.dev>
In-Reply-To: <609571@nixpkgs.nixlore.dev>
References: <609571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609571/commits/1ab718cf642a36a448ad4b3f274af4bb936a8cb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
index 7aef453c687e..036cbae0ac61 100644
--- a/pkgs/by-name/cl/cloudquery/package.nix
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -85,19 +85,19 @@ lib.makeOverridable (
   finalAttrs:
   buildGoModule (cliAttrs: {
     pname = "cloudquery";
-    version = "6.52.0";
+    version = "6.52.2";
     __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "cloudquery";
       repo = "cloudquery";
       tag = "v${cliAttrs.version}";
-      hash = "sha256-kBPpIsjXlHbyw+yeTUeCwpOOXMpCn598ccSRaffGoU4=";
+      hash = "sha256-Emv5MSHIS5bQLduR8inYZDquGQoSyOO6N8DegaZFBMA=";
     };
 
     modRoot = "cli";
 
-    vendorHash = "sha256-tLNsnCS0Fo8pFXFPLcEMCvF2d03+mdXDH8PDcEtEAvM=";
+    vendorHash = "sha256-Psqwa50W/77iRE3511oUqNHLAer7XCZpa+sJM/mTrWE=";
 
     subPackages = [
       "."
