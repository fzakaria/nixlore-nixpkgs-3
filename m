From: "Frederik Rietdijk" <freddyrietdijk@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python: hvac: 0.7.0 -> 0.7.2
Date: Thu, 17 Jan 2019 15:46:39 +0000
Message-ID: <54186.patch.49b382e3e567@nixpkgs.nixlore.dev>
In-Reply-To: <54186@nixpkgs.nixlore.dev>
References: <54186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54186/commits/49b382e3e5678c86ef1d176c2aeb80b9bd5065dc
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hvac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hvac/default.nix b/pkgs/development/python-modules/hvac/default.nix
index 340ba83567c2..4eda2d864c83 100644
--- a/pkgs/development/python-modules/hvac/default.nix
+++ b/pkgs/development/python-modules/hvac/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "hvac";
-  version = "0.7.0";
+  version = "0.7.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4fc3ca6b463200da5186a520ba7f6ce6d2873f9df0139e326665e9ea22514db3";
+    sha256 = "773775fa827c74299abd96079eeeeb0cefbb23b484195c03cff27d04716539ba";
   };
 
   propagatedBuildInputs = [ requests ];
