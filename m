From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emborg: 1.43 -> 1.44
Date: Wed, 30 Dec 2026 13:30:22 +0000
Message-ID: <609430.patch.c0a8bff95fe4@nixpkgs.nixlore.dev>
In-Reply-To: <609430@nixpkgs.nixlore.dev>
References: <609430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609430/commits/c0a8bff95fe472bac132e6729028c8b4d9c9d65f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emborg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/emborg/default.nix b/pkgs/development/python-modules/emborg/default.nix
index 5ed8fe4e521f..37696596c640 100644
--- a/pkgs/development/python-modules/emborg/default.nix
+++ b/pkgs/development/python-modules/emborg/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "emborg";
-  version = "1.43";
+  version = "1.44";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "emborg";
     tag = "v${version}";
-    hash = "sha256-b/nzAkWFOGPqr/cMX38WIQaOz7n+9d6gtMIgtFAd+yY=";
+    hash = "sha256-CyPS1eyCuMBfnytcxE67gOML2q6QRtCDIR6p6HWQSes=";
   };
 
   nativeBuildInputs = [ flit-core ];
