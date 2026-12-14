From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyramid: 2.1 -> 2.2a1
Date: Mon, 14 Dec 2026 11:51:28 +0000
Message-ID: <602292.patch.4335dec22bd3@nixpkgs.nixlore.dev>
In-Reply-To: <602292@nixpkgs.nixlore.dev>
References: <602292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602292/commits/4335dec22bd305c1937fefa431403e6c30529877
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid/default.nix b/pkgs/development/python-modules/pyramid/default.nix
index 1c72c8eceb96..f83326202856 100644
--- a/pkgs/development/python-modules/pyramid/default.nix
+++ b/pkgs/development/python-modules/pyramid/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyramid";
-  version = "2.1";
+  version = "2.2a1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Pylons";
     repo = "pyramid";
     tag = finalAttrs.version;
-    hash = "sha256-N0zH0BpS9ImSTWeADBOBSgLYI062sdLxTzwBENAawFc=";
+    hash = "sha256-erjCNcbYoOzVlgKVUE5PCmY1gC7QcCLR2DaRh6ivwb4=";
   };
 
   build-system = [ setuptools_80 ];
