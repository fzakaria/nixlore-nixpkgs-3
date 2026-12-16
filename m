From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigma-cli: 4.1.2 -> 4.2.0
Date: Wed, 16 Dec 2026 07:26:28 +0000
Message-ID: <603092.patch.98207ed17dc2@nixpkgs.nixlore.dev>
In-Reply-To: <603092@nixpkgs.nixlore.dev>
References: <603092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603092/commits/98207ed17dc258915a470b02d92624d6e5cd0fcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigma-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigma-cli/package.nix b/pkgs/by-name/si/sigma-cli/package.nix
index 4ddd82ba5b43..427003289305 100644
--- a/pkgs/by-name/si/sigma-cli/package.nix
+++ b/pkgs/by-name/si/sigma-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sigma-cli";
-  version = "4.1.2";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "sigma-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+/pNhgiN5F4JYAcoeyGATxq7A8nEunLpTyRavuNSGwA=";
+    hash = "sha256-c3AcIWmXHc9oQxVL07s4GggNJQ0cMnZF0H7BzkaLVcI=";
   };
 
   pythonRelaxDeps = [ "click" ];
