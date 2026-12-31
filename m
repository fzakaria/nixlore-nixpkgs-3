From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-technove: 2.1.3 -> 2.1.4
Date: Thu, 31 Dec 2026 22:23:55 +0000
Message-ID: <609972.patch.aa1ac35e44a9@nixpkgs.nixlore.dev>
In-Reply-To: <609972@nixpkgs.nixlore.dev>
References: <609972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609972/commits/aa1ac35e44a9d9e2771d14515a83a7075b5bcd44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-technove/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-technove/default.nix b/pkgs/development/python-modules/python-technove/default.nix
index 153fe5e95795..7b50f0f558b8 100644
--- a/pkgs/development/python-modules/python-technove/default.nix
+++ b/pkgs/development/python-modules/python-technove/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-technove";
-  version = "2.1.3";
+  version = "2.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Moustachauve";
     repo = "pytechnove";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8POreYBoGBKBsN+4EA7wenj90hKgqgFi1sfMp3S4/7Q=";
+    hash = "sha256-Ye6lOOrqaj8qh8s9TUJfCzqZVz7YZpzw/V9CXDnrwy8=";
   };
 
   build-system = [ poetry-core ];
