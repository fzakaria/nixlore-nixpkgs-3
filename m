From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.secure: 1.0.1 -> 2.0.2
Date: Sun, 26 Apr 2026 06:37:12 +0000
Message-ID: <513601.patch.4aa700a9dcd6@nixpkgs.nixlore.dev>
In-Reply-To: <513601@nixpkgs.nixlore.dev>
References: <513601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513601/commits/4aa700a9dcd65d6e2377c79ec4fb6e994558504e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/secure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/secure/default.nix b/pkgs/development/python-modules/secure/default.nix
index a0ac2c3a64b6..23e0c05eda32 100644
--- a/pkgs/development/python-modules/secure/default.nix
+++ b/pkgs/development/python-modules/secure/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "secure";
-  version = "1.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "typeerror";
     repo = "secure";
     tag = "v${version}";
-    hash = "sha256-lyosOejztFEINGKO0wAYv3PWBL7vpmAq+eQunwP9h5I=";
+    hash = "sha256-s5XU0r8xmv6IkltusCjJuEB3YTgy1RpdEPQHtA+gAR4=";
   };
 
   build-system = [ setuptools ];
