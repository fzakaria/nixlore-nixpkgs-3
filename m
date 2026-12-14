From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.sigimax: 1.1.1 -> 1.1.3
Date: Mon, 14 Dec 2026 17:27:44 +0000
Message-ID: <602403.patch.2220bb3cf6f3@nixpkgs.nixlore.dev>
In-Reply-To: <602403@nixpkgs.nixlore.dev>
References: <602403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602403/commits/2220bb3cf6f35958a60199272952686eb69dc14c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 7a19b32fb0679bfce3f1e04a1cdf323697a36ad1)
---
 pkgs/development/python-modules/sigimax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigimax/default.nix b/pkgs/development/python-modules/sigimax/default.nix
index 74ac36b8b0ba..1413f0401008 100644
--- a/pkgs/development/python-modules/sigimax/default.nix
+++ b/pkgs/development/python-modules/sigimax/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigimax";
-  version = "1.1.1";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataLab-Platform";
     repo = "SigimaX";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OrbAjw4wS9Fcg34ViO1bwWtZinipPIC50L9QYDr0iNs=";
+    hash = "sha256-TZs1fPYYqdATPrlwQq0FHhXLIh5Kw2zTplm04F8+BaI=";
   };
 
   build-system = [
