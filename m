From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ollama: 0.6.3 -> 0.6.5
Date: Sat, 19 Dec 2026 22:55:11 +0000
Message-ID: <604837.patch.b614a74f66bc@nixpkgs.nixlore.dev>
In-Reply-To: <604837@nixpkgs.nixlore.dev>
References: <604837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604837/commits/b614a74f66bc0c454e2558ad0a84087c79129f4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ollama/default.nix b/pkgs/development/python-modules/ollama/default.nix
index 5e0857d8c92f..08ec2265fbff 100644
--- a/pkgs/development/python-modules/ollama/default.nix
+++ b/pkgs/development/python-modules/ollama/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "ollama";
-  version = "0.6.3";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama-python";
     tag = "v${version}";
-    hash = "sha256-aRpLVBgdEX8JDrKQJ63MklmEm+7H9iJsoT6okFL3gZU=";
+    hash = "sha256-RYxiQVgXVQNta7i+LhPrGbixkls+NU9gghcJ4QWJMrc=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
