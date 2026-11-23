From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alexapy: 1.40.1 -> 1.40.3
Date: Mon, 23 Nov 2026 20:32:35 +0000
Message-ID: <592249.patch.aa727c62f98f@nixpkgs.nixlore.dev>
In-Reply-To: <592249@nixpkgs.nixlore.dev>
References: <592249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592249/commits/aa727c62f98f349da7df8be8bf9203089167d880
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alexapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index a099dbc590b0..019815cbd2dc 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.40.1";
+  version = "1.40.3";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jnqE41eL3SHOpSb6q97yGVkr8k+aEsr9lr0EfcOMffE=";
+    hash = "sha256-uQMP6/jV3xUgGb3/NlwyBbMGPIpkyf26qbCq8D/FG60=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
