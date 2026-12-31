From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humanbound: 2.18.0 -> 2.19.0
Date: Thu, 31 Dec 2026 16:04:06 +0000
Message-ID: <609878.patch.d4e7aba44137@nixpkgs.nixlore.dev>
In-Reply-To: <609878@nixpkgs.nixlore.dev>
References: <609878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609878/commits/d4e7aba44137f1a2cb3a04f29cc0f54493c07a14
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humanbound/humanbound/compare/v2.18.0...v2.19.0

Changelog: https://github.com/humanbound/humanbound/blob/refs/tags/v2.19.0/CHANGELOG.md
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
