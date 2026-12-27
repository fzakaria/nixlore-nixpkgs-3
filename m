From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.remarshal: 2.1.4 -> 2.1.5
Date: Sun, 27 Dec 2026 18:27:33 +0000
Message-ID: <608159.patch.e4fd8ef0d477@nixpkgs.nixlore.dev>
In-Reply-To: <608159@nixpkgs.nixlore.dev>
References: <608159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608159/commits/e4fd8ef0d47783c1031666a49fe81520a8b37f36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/remarshal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
index b563a6257128..8fd7a008b8f3 100644
--- a/pkgs/development/python-modules/remarshal/default.nix
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "remarshal";
-  version = "2.1.4"; # test with `nix-build pkgs/pkgs-lib/tests -A formats`
+  version = "2.1.5"; # test with `nix-build pkgs/pkgs-lib/tests -A formats`
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "remarshal-project";
     repo = "remarshal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QMz8XNdoI0ZNox7ah7flr67K7573y3rjWdHgOba1Rhg=";
+    hash = "sha256-VlNQj55nM2NBvf75cFeqS7+SQU8aLEyoi1zSuNLIai0=";
   };
 
   build-system = [ poetry-core ];
