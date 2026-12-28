From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-cs20151215: 7.4.3 -> 7.5.0
Date: Mon, 28 Dec 2026 05:13:02 +0000
Message-ID: <608353.patch.26f8b20ccc1b@nixpkgs.nixlore.dev>
In-Reply-To: <608353@nixpkgs.nixlore.dev>
References: <608353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608353/commits/26f8b20ccc1b35ca86795ca36fa0d99a19923faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index 552c4da1ded1..e6e7e24e4350 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.4.3";
+  version = "7.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-QBFGnKNKWXM3RQg3ai9lLjzwyQUt+P1f8lAscSg04L0=";
+    hash = "sha256-BjOcXoEExszITrkHPXf5ismWxY9vyuFAkFDxSXxnyo0=";
   };
 
   build-system = [ setuptools ];
