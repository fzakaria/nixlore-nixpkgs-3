From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python314Packages.assay: fix version date
Date: Thu, 21 May 2026 14:28:34 +0000
Message-ID: <522675.patch.6b3009322b84@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/6b3009322b84daf5047ff4684f531f6815cdf4ba
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/brandon-rhodes/assay/commit/74617d70e77afa09f58b3169cf496679ac5d5621 was made at 2024-03-09
---
 pkgs/development/python-modules/assay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/assay/default.nix b/pkgs/development/python-modules/assay/default.nix
index d4cdd4d04cf5..90487df98a40 100644
--- a/pkgs/development/python-modules/assay/default.nix
+++ b/pkgs/development/python-modules/assay/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "assay";
-  version = "0-unstable-2024-05-09";
+  version = "0-unstable-2024-03-09";
   pyproject = true;
 
   src = fetchFromGitHub {
