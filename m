From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.homevolt: 0.7.0 -> 0.8.0
Date: Tue, 15 Dec 2026 15:44:59 +0000
Message-ID: <602822.patch.ad6be1888664@nixpkgs.nixlore.dev>
In-Reply-To: <602822@nixpkgs.nixlore.dev>
References: <602822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602822/commits/ad6be1888664f052b6a71dec4eac233e3dc5d034
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homevolt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homevolt/default.nix b/pkgs/development/python-modules/homevolt/default.nix
index f11a3412fd49..c542a9291191 100644
--- a/pkgs/development/python-modules/homevolt/default.nix
+++ b/pkgs/development/python-modules/homevolt/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homevolt";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyHomevolt";
     tag = finalAttrs.version;
-    hash = "sha256-70as5Hi5/AR5o43/oRVIlW1f8P2pW6KpMSOlfGdWpfw=";
+    hash = "sha256-vtQhSpx5ph2yo/01LWeWOUL7BDdIC/jp6IcXIcS6TCw=";
   };
 
   build-system = [ setuptools ];
