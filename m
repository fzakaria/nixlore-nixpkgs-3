From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.eliot: 1.19.0 -> 1.19.1
Date: Sat, 21 Nov 2026 12:31:32 +0000
Message-ID: <591265.patch.7c394bd911c9@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7c394bd911c9d71c25a7215f8d50e3d1cde218c6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/itamarst/eliot/compare/1.19.0...1.19.1

Changelog: https://github.com/itamarst/eliot/blob/refs/tags/1.19.1/docs/source/news.rst
---
 pkgs/development/python-modules/eliot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index 7bf9dbffeae4..e1adaa4b7d21 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eliot";
-  version = "1.19.0";
+  version = "1.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "itamarst";
     repo = "eliot";
     tag = finalAttrs.version;
-    hash = "sha256-S7yjfyBE9eRmUT410PYSfKlrJtCaaFpOX+PPp1JjtyU=";
+    hash = "sha256-VIewls3Fb9goLD5u1erKmuFVE8FfeI2U9QNwi8jT3oc=";
   };
 
   build-system = [
