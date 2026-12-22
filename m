From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.teslemetry-stream: 1.5.0 -> 1.6.0
Date: Tue, 22 Dec 2026 22:29:11 +0000
Message-ID: <606177.patch.2db02e768bfb@nixpkgs.nixlore.dev>
In-Reply-To: <606177@nixpkgs.nixlore.dev>
References: <606177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606177/commits/2db02e768bfb0614ab04d753a0f052ab96582790
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/teslemetry-stream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/teslemetry-stream/default.nix b/pkgs/development/python-modules/teslemetry-stream/default.nix
index 2f30eafee709..5d43dca8a6bd 100644
--- a/pkgs/development/python-modules/teslemetry-stream/default.nix
+++ b/pkgs/development/python-modules/teslemetry-stream/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "teslemetry-stream";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-teslemetry-stream";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xcnq6qfv7+2OIpOO+RYTRzE+CQQjH6Qu1RsIkC50SKc=";
+    hash = "sha256-4B9MsWB+0LBqGF5oPiffFRsXRNZDcYtOlIRBvg9S6/M=";
   };
 
   build-system = [ setuptools ];
