From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lyngdorf: 2.3.0 -> 3.1.0
Date: Fri, 01 Jan 2027 19:26:55 +0000
Message-ID: <610256.patch.cae5d3fc114b@nixpkgs.nixlore.dev>
In-Reply-To: <610256@nixpkgs.nixlore.dev>
References: <610256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610256/commits/cae5d3fc114b743681974316f2f130604ec05786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lyngdorf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lyngdorf/default.nix b/pkgs/development/python-modules/lyngdorf/default.nix
index 28c93b517b1d..951c6c90dace 100644
--- a/pkgs/development/python-modules/lyngdorf/default.nix
+++ b/pkgs/development/python-modules/lyngdorf/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lyngdorf";
-  version = "2.3.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fishloa";
     repo = "lyngdorf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N9bKFHpZF9PR8W+WpWy+rza9lVA7bRdIr/7hK+VE9EM=";
+    hash = "sha256-wpAE6eWEZKlFd5tdBJwhd8LJqdhOuc44FRajzACqnF4=";
   };
 
   build-system = [ poetry-core ];
