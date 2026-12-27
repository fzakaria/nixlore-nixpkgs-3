From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.html5-parser: 0.5.0 -> 0.5.1
Date: Sun, 27 Dec 2026 04:46:05 +0000
Message-ID: <607914.patch.908c928d0479@nixpkgs.nixlore.dev>
In-Reply-To: <607914@nixpkgs.nixlore.dev>
References: <607914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607914/commits/908c928d0479871e751d90918e2a3cca579fe8d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227044605.MOGQm2CC1-WBX_5zn7Bk8ylzI8IAj7xOrXErcYT4pRA@z>

---
 pkgs/development/python-modules/html5-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html5-parser/default.nix b/pkgs/development/python-modules/html5-parser/default.nix
index a199b3bc7bba..e96ddf80deb1 100644
--- a/pkgs/development/python-modules/html5-parser/default.nix
+++ b/pkgs/development/python-modules/html5-parser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "html5-parser";
-  version = "0.5.0";
+  version = "0.5.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "html5-parser";
     tag = "v${version}";
-    hash = "sha256-ZwgSCE7ukx+nheQJWX5Rzb8i7kmQ0TMmDx181c/60rg=";
+    hash = "sha256-x3IuzQiIJL7dh/YBlmlm4taWnnaBkjC++NoUEvSmK9w=";
   };
 
   nativeBuildInputs = [ pkg-config ];
