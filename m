From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fonttools: 4.66.0 -> 4.69.1
Date: Sun, 27 Dec 2026 02:06:53 +0000
Message-ID: <607856.patch.a40bba07e93c@nixpkgs.nixlore.dev>
In-Reply-To: <607856@nixpkgs.nixlore.dev>
References: <607856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607856/commits/a40bba07e93c09262f228fdcf5d156ebed980354
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fonttools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index dc244677aada..adc13b60406b 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fonttools";
-  version = "4.66.0";
+  version = "4.69.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fonttools";
     repo = "fonttools";
     tag = finalAttrs.version;
-    hash = "sha256-ZY982pftxMstMubo+6fKDIHBXcUuJnkWWNkw4mfYjXA=";
+    hash = "sha256-B5U/gxIo+4/eJvlaq/8ml3MSSGuvxmG/jbYR16d8Lqo=";
   };
 
   build-system = [
