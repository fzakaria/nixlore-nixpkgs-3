From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labelbox: 7.18.0 -> 7.20.0
Date: Fri, 18 Dec 2026 04:23:21 +0000
Message-ID: <604058.patch.b32be879b3bb@nixpkgs.nixlore.dev>
In-Reply-To: <604058@nixpkgs.nixlore.dev>
References: <604058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604058/commits/b32be879b3bbe42a283b6f7425e95f420dbfa8ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labelbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 86b039295ccc..6e677bad904b 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "labelbox";
-  version = "7.18.0";
+  version = "7.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Labelbox";
     repo = "labelbox-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TjQk+1COHWfyT4th/Lyj3OIwfCfjwlMX1e8eb5x8Yu8=";
+    hash = "sha256-glPPlYUL/2KPgyaRTac5DZNFZnOMZSNIK+/CdVGBzqk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/labelbox";
