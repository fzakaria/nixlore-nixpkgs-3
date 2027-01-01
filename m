From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexcel-io: 0.6.8 -> 0.6.14
Date: Fri, 01 Jan 2027 07:44:40 +0000
Message-ID: <610072.patch.8fb141dabfa2@nixpkgs.nixlore.dev>
In-Reply-To: <610072@nixpkgs.nixlore.dev>
References: <610072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610072/commits/8fb141dabfa2a649114ea1e6673601f7a12c3a9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexcel-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-io/default.nix b/pkgs/development/python-modules/pyexcel-io/default.nix
index 5017bf8effdf..c02ff299e02d 100644
--- a/pkgs/development/python-modules/pyexcel-io/default.nix
+++ b/pkgs/development/python-modules/pyexcel-io/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexcel-io";
-  version = "0.6.8";
+  version = "0.6.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyexcel";
     repo = "pyexcel-io";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UPUMj9x6Vbecht6K/TfkM3/BZeTSnIoS2k74YYVSVWI=";
+    hash = "sha256-mQPJs6XrPxJZD8WszKWAThjpTOuQbMPnw+DD4MLRDWM=";
   };
 
   build-system = [ setuptools ];
