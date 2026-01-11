From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.svg-path: 7.0 -> 7.1
Date: Sun, 11 Jan 2026 05:17:28 +0000
Message-ID: <478929.patch.c11b06862350@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/c11b068623506c43767aa2759b70506f60bb0dcd
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svg-path/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svg-path/default.nix b/pkgs/development/python-modules/svg-path/default.nix
index 36ce74b5fd1b..6ccbbf7b3229 100644
--- a/pkgs/development/python-modules/svg-path/default.nix
+++ b/pkgs/development/python-modules/svg-path/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "svg.path";
-  version = "7.0";
+  version = "7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "regebro";
     repo = "svg.path";
     tag = version;
-    hash = "sha256-x1u56O3HilA7Zmkrsot6Nh9E1e88qHwYnk1ySs08tbQ=";
+    hash = "sha256-1dHswQLJnpOINyMub0U95FLoN/CML04sVPCm6nZBU4o=";
   };
 
   build-system = [ setuptools ];
