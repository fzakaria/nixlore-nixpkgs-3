From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-atlas-cli: 1.60.2 -> 1.60.3
Date: Sun, 20 Dec 2026 08:32:17 +0000
Message-ID: <604979.patch.6364e23ce94d@nixpkgs.nixlore.dev>
In-Reply-To: <604979@nixpkgs.nixlore.dev>
References: <604979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604979/commits/6364e23ce94d49ff55d086e0f430523d3718819a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-atlas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
index 69ae9bcf39ec..436214fbfb3a 100644
--- a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
@@ -13,16 +13,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "mongodb-atlas-cli";
-  version = "1.60.2";
+  version = "1.60.3";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-atlas-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XSlte4BeFcuCmoxPCldLpBXd2x9Kc6wreVOqFqD9oZA=";
+    hash = "sha256-KvGKCtjm20kHwEpZLtemDpYDa4/7PedizPZlP0Yh/uo=";
   };
 
-  vendorHash = "sha256-bmqgQJchFtB6fuGE4qxaNlvVMCxlDWLg4WtCCaUL68A=";
+  vendorHash = "sha256-kzsRBAyhfwYDYCVOiXtV5mYoiyOag3Y7fGr7nGPhLws=";
 
   nativeBuildInputs = [ installShellFiles ];
 
