From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.doclang: 0.11.0 -> 0.12.0
Date: Sat, 07 Nov 2026 13:14:14 +0000
Message-ID: <584476.patch.1675f725f9d4@nixpkgs.nixlore.dev>
In-Reply-To: <584476@nixpkgs.nixlore.dev>
References: <584476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584476/commits/1675f725f9d4b5ab8c63bb3db1ca0f100965e988
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/doclang-project/doclang/compare/v0.11.0...v0.12.0

Changelog: https://github.com/doclang-project/doclang/blob/v0.12.0/CHANGELOG.md
---
 pkgs/development/python-modules/doclang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
index d747ba2fbe4b..2c18500de36f 100644
--- a/pkgs/development/python-modules/doclang/default.nix
+++ b/pkgs/development/python-modules/doclang/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "doclang";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doclang-project";
     repo = "doclang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7kmQA8oEXxXqvhKjfTkOO8ADv3DAnNBwMwCJc6rNv7s=";
+    hash = "sha256-qYNcx/R4t33AL5gPD+fC1p8aNAuOH+T3W2kG/wi32+g=";
   };
 
   build-system = [
