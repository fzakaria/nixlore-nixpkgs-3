From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python314Packages.misaki: fix version date
Date: Thu, 21 May 2026 14:28:45 +0000
Message-ID: <522675.patch.4c121b437ad3@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/4c121b437ad36fbf804554d5c0298ed2bae04d4b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hexgrad/misaki/commit/49ddead831fc1a46beab3f9cb6064d93fd3f6347 was made at 2025-04-30
---
 pkgs/development/python-modules/misaki/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/misaki/default.nix b/pkgs/development/python-modules/misaki/default.nix
index 4a11832b131a..5c513b03c2b4 100644
--- a/pkgs/development/python-modules/misaki/default.nix
+++ b/pkgs/development/python-modules/misaki/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage {
   pname = "misaki";
-  version = "0-unstable-2025-06-16";
+  version = "0-unstable-2025-04-30";
   pyproject = true;
 
   src = fetchFromGitHub {
