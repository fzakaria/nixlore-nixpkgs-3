From: "Member Betty" <45791182+memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-google-auth: use python36 (#52445)
Date: Tue, 18 Dec 2018 11:07:49 +0000
Message-ID: <52470.patch.d4b2e26951d1@nixpkgs.nixlore.dev>
In-Reply-To: <52470@nixpkgs.nixlore.dev>
References: <52470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52470/commits/d4b2e26951d1e148a2020c8841d9f1f6a41d9dea
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef4928b0b91d..b27217d647ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -622,7 +622,7 @@ in
 
   aws-env = callPackage ../tools/admin/aws-env { };
 
-  aws-google-auth = pythonPackages.callPackage ../tools/admin/aws-google-auth { };
+  aws-google-auth = python36Packages.callPackage ../tools/admin/aws-google-auth { };
 
   aws-okta = callPackage ../tools/security/aws-okta { };
 
