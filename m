From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python: python-statsd: 1.6.0 -> 2.1.0
Date: Mon, 12 Nov 2018 13:20:00 +0000
Message-ID: <50269.patch.7d835a39a89c@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/7d835a39a89c309b3b50964c948d7c384541e1ce
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python_statsd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python_statsd/default.nix b/pkgs/development/python-modules/python_statsd/default.nix
index 744894212c71..d6b262d9aa35 100644
--- a/pkgs/development/python-modules/python_statsd/default.nix
+++ b/pkgs/development/python-modules/python_statsd/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "python-statsd";
-  version = "1.6.0";
+  version = "2.1.0";
   disabled = isPy3k;  # next release will be py3k compatible
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3d2fc153e0d894aa9983531ef47d20d75bd4ee9fd0e46a9d82f452dde58a0a71";
+    sha256 = "d2c573d325d0f015b4d79f0d0f8c88dd8413d7b9ef890c09076a9b6089ab301c";
   };
 
   buildInputs = [ mock nose coverage ];
