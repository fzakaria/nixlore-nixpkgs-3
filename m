From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.sigimax: 1.1.1 -> 1.1.2
Date: Wed, 09 Dec 2026 05:18:28 +0000
Message-ID: <599695.patch.0259416b0aca@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/0259416b0acadcb4a6bcb0b779400d1152db03b4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209051828.VsY1fgFP0MB318egZ7kViHyWLaIuYLXhseprcqnSmJg@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/sigimax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigimax/default.nix b/pkgs/development/python-modules/sigimax/default.nix
index 74ac36b8b0ba..8ec78700f13d 100644
--- a/pkgs/development/python-modules/sigimax/default.nix
+++ b/pkgs/development/python-modules/sigimax/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigimax";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "SigimaX";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OrbAjw4wS9Fcg34ViO1bwWtZinipPIC50L9QYDr0iNs=";
+    hash = "sha256-xmnHPlXoOw58TD9IRJOfAO9V+Q26Ei4GC3zuBTln2uo=";
   };
 
   build-system = [
