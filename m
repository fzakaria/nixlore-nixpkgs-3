From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.altcha: 2.5.0 -> 2.6.0
Date: Tue, 22 Dec 2026 00:31:40 +0000
Message-ID: <605782.patch.a34992a42b70@nixpkgs.nixlore.dev>
In-Reply-To: <605782@nixpkgs.nixlore.dev>
References: <605782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605782/commits/a34992a42b70a39c3da7f318b37d16fe0d71f929
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222003140.CeJWVoPYXn4tf-_KE7kZ9e2KDuTEiLynqKTgRL2I634@z>

---
 pkgs/development/python-modules/altcha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/altcha/default.nix b/pkgs/development/python-modules/altcha/default.nix
index 60721d6d8c92..01bc66e208c4 100644
--- a/pkgs/development/python-modules/altcha/default.nix
+++ b/pkgs/development/python-modules/altcha/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "altcha";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "altcha-org";
     repo = "altcha-lib-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-msckyvTqcgh0w4ez/GuTDpmCRLU5F1M92pSUZHhHHmU=";
+    hash = "sha256-+M8opXrgvG/L65Wtk/KTeZ4o+jdg0muowT8lInXkUCk=";
   };
 
   build-system = [ setuptools ];
