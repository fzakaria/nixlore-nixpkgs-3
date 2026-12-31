From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humanbound: 2.18.0 -> 2.19.0
Date: Thu, 31 Dec 2026 01:16:51 +0000
Message-ID: <609666.patch.95176beb8cd7@nixpkgs.nixlore.dev>
In-Reply-To: <609666@nixpkgs.nixlore.dev>
References: <609666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609666/commits/95176beb8cd70caec7ed24f4db10ded863c37749
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
index dc86750eb964..0421f90ebc62 100644
--- a/pkgs/development/python-modules/humanbound/default.nix
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound";
-  version = "2.18.0";
+  version = "2.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wtDWlUuSprQYY0QLlhOFrG3xWkgxrfJykw2kZ5VZxZ4=";
+    hash = "sha256-TX9xMsKTM1QJLB9kCcZO0H6a8mmOvgpPoErihdakWIQ=";
   };
 
   build-system = [ setuptools ];
