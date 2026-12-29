From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioeagle: 1.1.1 -> 1.2.0
Date: Tue, 29 Dec 2026 21:51:54 +0000
Message-ID: <609151.patch.5b36b2b5984e@nixpkgs.nixlore.dev>
In-Reply-To: <609151@nixpkgs.nixlore.dev>
References: <609151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609151/commits/5b36b2b5984e705eb65ec85d6dab81610ad0bb22
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioeagle/compare/1.1.1...1.2.0

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/1.2.0
---
 pkgs/development/python-modules/aioeagle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioeagle/default.nix b/pkgs/development/python-modules/aioeagle/default.nix
index c045c9dbec7b..40c1cd60e1e2 100644
--- a/pkgs/development/python-modules/aioeagle/default.nix
+++ b/pkgs/development/python-modules/aioeagle/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioeagle";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioeagle";
     tag = finalAttrs.version;
-    hash = "sha256-MJTq8mWdn+QvLhagPwmdXVcGnDB8Y+2ivBFV6h9vnDU=";
+    hash = "sha256-2csLC9l6EIYSBVNGtFdkKLZVrgcmIwL3IfhPdtrEz4c=";
   };
 
   build-system = [ setuptools ];
