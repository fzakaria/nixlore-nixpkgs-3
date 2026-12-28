From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.starkbank-ecdsa: 2.3.1 -> 3.0.1
Date: Mon, 28 Dec 2026 00:55:09 +0000
Message-ID: <608285.patch.33d599768a4f@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/33d599768a4f87b6bbc1999042c26fcd63c4abe5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starkbank-ecdsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starkbank-ecdsa/default.nix b/pkgs/development/python-modules/starkbank-ecdsa/default.nix
index ecb04e1a5fda..ca04e8b79c18 100644
--- a/pkgs/development/python-modules/starkbank-ecdsa/default.nix
+++ b/pkgs/development/python-modules/starkbank-ecdsa/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "starkbank-ecdsa";
-  version = "2.3.1";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkbank";
     repo = "ecdsa-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5yF2tVCgHJX++NncWiYfLE0P98Sxy91VN3qgc8PSLOI=";
+    hash = "sha256-UStxlqwGvzawBCtPGoJfuAd9s8gEBfNqRd8vfDfik10=";
   };
 
   build-system = [ setuptools ];
