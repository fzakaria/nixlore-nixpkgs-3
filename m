From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.prefect: 3.9.9 -> 3.10.0
Date: Fri, 01 Jan 2027 23:23:48 +0000
Message-ID: <610352.patch.7308113d7b40@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/7308113d7b40c69ab3598a85649ff6279d68495a
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prefect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index a93780903e6e..8e2c2e3bc862 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -91,14 +91,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.9.9";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-xEhFVQn3jyRC6vYQTrqOgIdt1KeFNjFgKNINW1NYg20=";
+    hash = "sha256-a1njuTyDo/IvSQdPecgBKS0H4vYLzKDnagoah5Hlk54=";
   };
 
   postPatch = ''
