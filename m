From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smart-open: 9.0.3 -> 10.1.0
Date: Tue, 24 Nov 2026 13:59:48 +0000
Message-ID: <592581.patch.dc98a8069f5d@nixpkgs.nixlore.dev>
In-Reply-To: <592581@nixpkgs.nixlore.dev>
References: <592581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592581/commits/dc98a8069f5ddcb7cf85946145b1626a07a3b175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smart-open/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 4fa269331c47..4b856c4fcf9f 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smart-open";
-  version = "9.0.3";
+  version = "10.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piskvorky";
     repo = "smart_open";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aKXinZFw3tr4VXK/f9iPPa8N6WE4rr13GCw17rVAu0o=";
+    hash = "sha256-0CBi3eHIDQEBUpkzE3iAz1XEenZvm8PXAQlaHKMFEUM=";
   };
 
   build-system = [
