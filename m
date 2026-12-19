From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-cli: 2.0.12 -> 2.0.13
Date: Sat, 19 Dec 2026 16:12:37 +0000
Message-ID: <604718.patch.d22020c49cb8@nixpkgs.nixlore.dev>
In-Reply-To: <604718@nixpkgs.nixlore.dev>
References: <604718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604718/commits/d22020c49cb8f6932357ef63e91218cec93a4678
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
index 998e671f3b05..3113399f7087 100644
--- a/pkgs/by-name/mo/mongodb-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-cli/package.nix
@@ -11,16 +11,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "mongodb-cli";
-  version = "2.0.12";
+  version = "2.0.13";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RwRfJCibOpyP8yuxGiFTPGurq+VffWuy6nlu7UG3IiA=";
+    hash = "sha256-uz0dC050Onl2NWmN4SLDeF/oqKPeg/6CuGshZxPm+uo=";
   };
 
-  vendorHash = "sha256-83RcJ0bAxYKpeZ4FDxN5UII5/+bWiW9JT/gktuWiMCA=";
+  vendorHash = "sha256-Ciaxv+vbXPzmVzJ6UoJBxqB/pMk15K3XZTCvPFfO/3A=";
 
   subPackages = [ "cmd/mongocli" ];
 
