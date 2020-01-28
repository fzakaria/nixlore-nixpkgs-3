From: "Taito Horiuchi" <taito.horiuchi@relexsolutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackage.robotframework-requests: 0.6.2 -> 0.6.3
Date: Tue, 28 Jan 2020 14:02:12 +0000
Message-ID: <78708.patch.5bf52c3bdc03@nixpkgs.nixlore.dev>
In-Reply-To: <78708@nixpkgs.nixlore.dev>
References: <78708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78708/commits/5bf52c3bdc03862ca339f99258b52471e744e2c1
X-GitHub-Login: talkara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework-requests/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-requests/default.nix b/pkgs/development/python-modules/robotframework-requests/default.nix
index 141353ee1d46..9baf3e40227a 100644
--- a/pkgs/development/python-modules/robotframework-requests/default.nix
+++ b/pkgs/development/python-modules/robotframework-requests/default.nix
@@ -8,12 +8,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.6.2";
+  version = "0.6.3";
   pname = "robotframework-requests";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "30669de238f7efd171ccab1c19c7f30ed6b77f43db534c173c1fa1568194d4cb";
+    sha256 = "f29844eee373775fd590b80f80a7d5a4325094a4f0a3c48e972d24712dbd2ce4";
   };
 
   buildInputs = [ unittest2 ];
