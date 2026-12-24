From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinytuya: 1.21.2 -> 1.22.0
Date: Thu, 24 Dec 2026 06:32:34 +0000
Message-ID: <606798.patch.471996b69c8b@nixpkgs.nixlore.dev>
In-Reply-To: <606798@nixpkgs.nixlore.dev>
References: <606798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606798/commits/471996b69c8b1fdad218560eb9c3fdd8cf6ccfbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinytuya/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinytuya/default.nix b/pkgs/development/python-modules/tinytuya/default.nix
index 39ce3bf158fc..1de4bcf5a9ea 100644
--- a/pkgs/development/python-modules/tinytuya/default.nix
+++ b/pkgs/development/python-modules/tinytuya/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "tinytuya";
-  version = "1.21.2";
+  version = "1.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jasonacox";
     repo = "tinytuya";
     tag = "v${version}";
-    hash = "sha256-PXq+mcZZ5eTiemeJdJTNMD2gPEqMuznVD7rvib1ziXw=";
+    hash = "sha256-t9cooA/ykEMpolcZzHfHXDmNwizzpMQv2FuQppaJid0=";
   };
 
   build-system = [ setuptools ];
