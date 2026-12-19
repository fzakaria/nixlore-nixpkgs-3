From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compressed-tensors: 0.20.1 -> 0.21.0
Date: Sat, 19 Dec 2026 16:42:35 +0000
Message-ID: <604725.patch.2cdc80ed8327@nixpkgs.nixlore.dev>
In-Reply-To: <604725@nixpkgs.nixlore.dev>
References: <604725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604725/commits/2cdc80ed8327c7471c276c90ab3e3a355283141e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/compressed-tensors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index db1da3787e09..a70fa24bf73a 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -30,7 +30,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "compressed-tensors";
-  version = "0.20.1";
+  version = "0.21.0";
   pyproject = true;
 
   # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     owner = "vllm-project";
     repo = "compressed-tensors";
     tag = finalAttrs.version;
-    hash = "sha256-4ZpqAqXk6nn4IkGeXnzWheP2MBJxVqRBtjVbRSqpl9g=";
+    hash = "sha256-A6KjRjvfy2S5VtESajJ7KRFayIa79z4qovOZI5lZp5o=";
   };
 
   postPatch = ''
