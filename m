From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-splunk: 3.1.0 -> 3.3.0
Date: Sat, 12 Dec 2026 16:11:46 +0000
Message-ID: <601412.patch.2c802b6d9437@nixpkgs.nixlore.dev>
In-Reply-To: <601412@nixpkgs.nixlore.dev>
References: <601412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601412/commits/2c802b6d9437bee8c6cef9dd22371f13cd39ca34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-splunk/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
index a54b37766a14..3d0267cdb2f9 100644
--- a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-splunk";
-  version = "3.1.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-splunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9P07FtR8QkLUnS9aBehYvx+cBbmiz5kPyjbW70cbNeQ=";
+    hash = "sha256-uvJIxFuktuym9oGOkAihF7GFQzatr03FxZIKYgzQWY4=";
   };
 
   build-system = [ poetry-core ];
