From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] humanbound: 2.17.0 -> 2.18.0
Date: Sat, 19 Dec 2026 09:40:07 +0000
Message-ID: <604580.patch.9b54472fcccf@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/9b54472fcccf11729669bf12db48d652ff6c9b22
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanbound/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
index 2da78fa88189..dc86750eb964 100644
--- a/pkgs/development/python-modules/humanbound/default.nix
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound";
-  version = "2.17.0";
+  version = "2.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NmuzWseLzKXpfOS+gsbibOU7f/XSNlq5M7FYY/jzyWw=";
+    hash = "sha256-wtDWlUuSprQYY0QLlhOFrG3xWkgxrfJykw2kZ5VZxZ4=";
   };
 
   build-system = [ setuptools ];
