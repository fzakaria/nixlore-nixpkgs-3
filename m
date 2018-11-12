From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python: python-keyczar: 0.71c -> 0.716
Date: Mon, 12 Nov 2018 13:19:57 +0000
Message-ID: <50269.patch.5b4261a374f9@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/5b4261a374f9dc5c35f0b75d12f16bbce8cedd18
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python_keyczar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python_keyczar/default.nix b/pkgs/development/python-modules/python_keyczar/default.nix
index b2cbe101f3d2..da4f3ed529ec 100644
--- a/pkgs/development/python-modules/python_keyczar/default.nix
+++ b/pkgs/development/python-modules/python_keyczar/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "python-keyczar";
-  version = "0.71c";
+  version = "0.716";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "18mhiwqq6vp65ykmi8x3i5l3gvrvrrr8z2kv11z1rpixmyr7sw1p";
+    sha256 = "f9b614112dc8248af3d03b989da4aeca70e747d32fe7e6fce9512945365e3f83";
   };
 
   buildInputs = [ pyasn1 pycrypto ];
