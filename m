From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvesync: 3.5.1 -> 3.7.0
Date: Tue, 29 Dec 2026 12:31:52 +0000
Message-ID: <608914.patch.823c6f084190@nixpkgs.nixlore.dev>
In-Reply-To: <608914@nixpkgs.nixlore.dev>
References: <608914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608914/commits/823c6f084190f8832fc1b6c1a914b4797d8af87a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvesync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvesync/default.nix b/pkgs/development/python-modules/pyvesync/default.nix
index daf7f6f0c804..35a81d41a3d1 100644
--- a/pkgs/development/python-modules/pyvesync/default.nix
+++ b/pkgs/development/python-modules/pyvesync/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvesync";
-  version = "3.5.1";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "webdjoe";
     repo = "pyvesync";
     tag = finalAttrs.version;
-    hash = "sha256-rq21Rbs3grD9IeyqAGYPKDnoMs4YcCc9ul3HtrPsCiY=";
+    hash = "sha256-QFZZ2Dgyh3+nLr2Kh6xZBPtprxD08k3aKrx/8nrqf08=";
   };
 
   build-system = [ setuptools ];
