From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-crowdstrike: 3.0.0 -> 4.0.0
Date: Mon, 14 Dec 2026 19:41:03 +0000
Message-ID: <602441.patch.913183abe254@nixpkgs.nixlore.dev>
In-Reply-To: <602441@nixpkgs.nixlore.dev>
References: <602441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602441/commits/913183abe254efa0db4c415bedcff22dd013c6dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-crowdstrike/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix b/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
index 77dd482e156e..1b9471f48323 100644
--- a/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-crowdstrike/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-crowdstrike";
-  version = "3.0.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-crowdstrike";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c7+4/55rrVVVdw2Yy8emoiWkyKlCgP4PKdAa1XW+aYM=";
+    hash = "sha256-enNC7rKrlLV5q+cSIQ39cJfKmJlv3Shegk/2I5dtOw0=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
