From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynmeagps: 1.2.1 -> 1.2.2
Date: Tue, 22 Dec 2026 19:35:24 +0000
Message-ID: <606087.patch.a46dd319b2f9@nixpkgs.nixlore.dev>
In-Reply-To: <606087@nixpkgs.nixlore.dev>
References: <606087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606087/commits/a46dd319b2f9bdaef99d8777510c8d262557b1a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynmeagps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
index fffa29b4c1fc..4b4c1da041f7 100644
--- a/pkgs/development/python-modules/pynmeagps/default.nix
+++ b/pkgs/development/python-modules/pynmeagps/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynmeagps";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "semuconsulting";
     repo = "pynmeagps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y59vDGWvyDT/OdrxoQZqkAwLRKzkPljyW5de6tc+ve8=";
+    hash = "sha256-7aIaEPTFIvgTrhV8Qt12iLHChPTRDWIJV2if9+ruPZo=";
   };
 
   build-system = [ setuptools ];
