From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.46 -> 2.5.48
Date: Fri, 01 Jan 2027 14:38:20 +0000
Message-ID: <610171.patch.0bd1d230e75c@nixpkgs.nixlore.dev>
In-Reply-To: <610171@nixpkgs.nixlore.dev>
References: <610171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610171/commits/0bd1d230e75c7b27134e3a7aeadb967efe0a4f4d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.46...2.5.48

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.48
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index e93a284f8a93..6eb3ae248030 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.46";
+  version = "2.5.48";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-feusKOZW8MDdIqYJLRPMHJkrqHOTjHs1RJAgYtrxT1o=";
+    hash = "sha256-/ROEV6sBGynDXwMQWR8/4S1OC3uUsbePslUlOatCmQk=";
   };
 
   build-system = [
