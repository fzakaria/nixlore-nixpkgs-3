From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovlc: 0.8.0 -> 0.17.6
Date: Tue, 29 Dec 2026 22:07:22 +0000
Message-ID: <609160.patch.f661f1ba4d87@nixpkgs.nixlore.dev>
In-Reply-To: <609160@nixpkgs.nixlore.dev>
References: <609160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609160/commits/f661f1ba4d8759b3eed55a745ad6337314a43635
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MartinHjelmare/aiovlc/compare/v0.8.0...v0.17.6

Changelog: https://github.com/MartinHjelmare/aiovlc/blob/v0.17.6/CHANGELOG.md
---
 pkgs/development/python-modules/aiovlc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovlc/default.nix b/pkgs/development/python-modules/aiovlc/default.nix
index dbed6accfc0c..6dbee1b72e39 100644
--- a/pkgs/development/python-modules/aiovlc/default.nix
+++ b/pkgs/development/python-modules/aiovlc/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovlc";
-  version = "0.8.0";
+  version = "0.17.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aiovlc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/mKlxkzPdGW7kRS4Lgo6s0z2ADQy5BlTMpaPNrUckJk=";
+    hash = "sha256-aipCNWEzJ1+XjpmWIQBgB2nfbMAv4va4m9T/hlxseII=";
   };
 
   build-system = [ setuptools ];
