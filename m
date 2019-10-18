From: "Tomas Susanka" <tsusanka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.pip: 19.2.3 -> 19.3.1
Date: Fri, 18 Oct 2019 10:37:21 +0000
Message-ID: <71327.patch.be906d4153c0@nixpkgs.nixlore.dev>
In-Reply-To: <71327@nixpkgs.nixlore.dev>
References: <71327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71327/commits/be906d4153c0053d946ab77dd3d490ad78774274
X-GitHub-Login: tsusanka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 9892d02b3922..ef61e7eb676e 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "pip";
-  version = "19.2.3";
+  version = "19.3.1";
   format = "other";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e7a31f147974362e6c82d84b91c7f2bdf57e4d3163d3d454e6c3e71944d67135";
+    sha256 = "21207d76c1031e517668898a6b46a9fb1501c7a4710ef5dfd6a40ad9e6757ea7";
   };
 
   nativeBuildInputs = [ bootstrapped-pip ];
