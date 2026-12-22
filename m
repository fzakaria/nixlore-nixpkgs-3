From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyro-ppl: 1.9.2 -> 1.9.3
Date: Tue, 22 Dec 2026 11:02:47 +0000
Message-ID: <605950.patch.0b8a6ab89067@nixpkgs.nixlore.dev>
In-Reply-To: <605950@nixpkgs.nixlore.dev>
References: <605950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605950/commits/0b8a6ab89067f094710cd48630eb176aecff7f11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyro-ppl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
index c1510abd6409..1391bb3ed782 100644
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ b/pkgs/development/python-modules/pyro-ppl/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyro-ppl";
-  version = "1.9.2";
+  version = "1.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "pyro";
     tag = finalAttrs.version;
-    hash = "sha256-P33neKtdBoIjKjv8KvoECOtlyaLEyb1spDwyGhPAVHk=";
+    hash = "sha256-PdOS2568bSIEAFNm+jXiZv/lvEHGSMqjPd9vDOoq+yw=";
   };
 
   build-system = [ setuptools ];
