From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.pysigma-pipeline-sysmon: 3.0.0 -> 3.1.0
Date: Mon, 28 Dec 2026 00:55:19 +0000
Message-ID: <608285.patch.653fd5bfbc1b@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/653fd5bfbc1b4d9b90c7e0862ae12bdb91ed4ea9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-pipeline-sysmon/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix b/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix
index 9cdae722ec9d..995fdf1491eb 100644
--- a/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix
+++ b/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pysigma-pipeline-sysmon";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-pipeline-sysmon";
     tag = "v${version}";
-    hash = "sha256-yEehuQerF6xNILI6VvDNNd9CUPz2jEvzDJRb/XOmNUs=";
+    hash = "sha256-CCrdEVWjTbY4u71uw8gnHMcSM291pkCUOlnCm0lio4Y=";
   };
 
   build-system = [ poetry-core ];
