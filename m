From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.snowplow-tracker: 1.1.0 -> 1.1.1
Date: Sat, 21 Nov 2026 12:31:45 +0000
Message-ID: <591265.patch.4d94fb05fa15@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4d94fb05fa1570542c5bb65ae80600107580abf9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snowplow-tracker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowplow-tracker/default.nix b/pkgs/development/python-modules/snowplow-tracker/default.nix
index 9b31712d8109..a194e82adec6 100644
--- a/pkgs/development/python-modules/snowplow-tracker/default.nix
+++ b/pkgs/development/python-modules/snowplow-tracker/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "snowplow-tracker";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowplow";
     repo = "snowplow-python-tracker";
     tag = finalAttrs.version;
-    hash = "sha256-GfKMoMUUOxiUcUVdDc6YGgO+CVRvFjDtqQU/FrTO41U=";
+    hash = "sha256-uLVX5dTGWGjeDciOsYeDwJuMMpaJ0nyTIWqJNb6E5II=";
   };
 
   build-system = [ setuptools ];
