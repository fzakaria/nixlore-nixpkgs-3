From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hcs-utils: 2.1.0 -> 2.1
Date: Thu, 28 Aug 2025 18:00:38 +0000
Message-ID: <437983.patch.52f42532549f@nixpkgs.nixlore.dev>
In-Reply-To: <437983@nixpkgs.nixlore.dev>
References: <437983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437983/commits/52f42532549f373774a4181f7dc279bb55cc6c23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hcs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
index b66e11bc5f27..e60bdc800de5 100644
--- a/pkgs/development/python-modules/hcs-utils/default.nix
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "hcs-utils";
-  version = "2.1.0";
+  version = "2.1";
   pyproject = true;
 
   src = fetchFromGitLab {
