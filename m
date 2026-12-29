From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xknxproject: 3.12.0 -> 3.12.1
Date: Tue, 29 Dec 2026 21:52:06 +0000
Message-ID: <609152.patch.fa589c45db48@nixpkgs.nixlore.dev>
In-Reply-To: <609152@nixpkgs.nixlore.dev>
References: <609152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609152/commits/fa589c45db48f50364583e6c7b75b1c9919ef8f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XKNX/xknxproject/compare/3.12.0...3.12.1

Changelog: https://github.com/XKNX/xknxproject/releases/tag/3.12.1
---
 pkgs/development/python-modules/xknxproject/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknxproject/default.nix b/pkgs/development/python-modules/xknxproject/default.nix
index 8e3d82135549..eb93060378fb 100644
--- a/pkgs/development/python-modules/xknxproject/default.nix
+++ b/pkgs/development/python-modules/xknxproject/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "xknxproject";
-  version = "3.12.0";
+  version = "3.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "xknxproject";
     tag = version;
-    hash = "sha256-tAWms9ZJs5t37YoJQcycQ2R++06Q0Qc3fZYBOAfOlik=";
+    hash = "sha256-YBWc09DhPpGrnfj1I6N+6e+h/PwAVRrhFQ0aee23OW0=";
   };
 
   build-system = [ setuptools ];
