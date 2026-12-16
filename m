From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-parsing: 0.1.9 -> 0.1.10
Date: Wed, 16 Dec 2026 15:54:48 +0000
Message-ID: <603246.patch.3e64e92a9b39@nixpkgs.nixlore.dev>
In-Reply-To: <603246@nixpkgs.nixlore.dev>
References: <603246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603246/commits/3e64e92a9b3947dd8ca8bd2eb08d33c79152555d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lebrice/SimpleParsing/compare/v0.1.9...v0.1.10

Changelog: https://github.com/lebrice/SimpleParsing/releases/tag/v0.1.10
---
 pkgs/development/python-modules/simple-parsing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
index 7ef6d19822ff..1f3f58751a68 100644
--- a/pkgs/development/python-modules/simple-parsing/default.nix
+++ b/pkgs/development/python-modules/simple-parsing/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simple-parsing";
-  version = "0.1.9";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lebrice";
     repo = "SimpleParsing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tSQgyxJ0INGQkmqRmzVgKwBd/JXr3OTecdNSfc9Nf94=";
+    hash = "sha256-BmKciIv2rtIL7IVQrQrGqjWUAY8mleYfSTW9l0QF4hw=";
   };
 
   build-system = [
