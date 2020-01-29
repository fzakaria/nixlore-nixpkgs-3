From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.regex 2019.12.20 -> 2020.8.1
Date: Wed, 29 Jan 2020 09:14:15 +0000
Message-ID: <78754.patch.a7b890985513@nixpkgs.nixlore.dev>
In-Reply-To: <78754@nixpkgs.nixlore.dev>
References: <78754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78754/commits/a7b890985513cad46c7a158553890d9b52f11d87
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index 5a0cb50903a7..ddb076d32ace 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "regex";
-  version = "2019.12.20";
+  version = "2020.1.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "106e25a841921d8259dcef2a42786caae35bc750fb996f830065b3dfaa67b77e";
+    sha256 = "0lc3fzh72w7hqxihf8ixfhj0p5lhki5jwvrv7crb08lqiwr29x6h";
   };
 
   postCheck = ''
