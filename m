From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastprogress: 1.1.6 -> 1.1.10
Date: Wed, 30 Dec 2026 06:08:30 +0000
Message-ID: <609304.patch.7a3c8b48b55d@nixpkgs.nixlore.dev>
In-Reply-To: <609304@nixpkgs.nixlore.dev>
References: <609304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609304/commits/7a3c8b48b55d335dafefc955ad5113f0affb4a76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastprogress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastprogress/default.nix b/pkgs/development/python-modules/fastprogress/default.nix
index 632245c5a3a9..799a5810534e 100644
--- a/pkgs/development/python-modules/fastprogress/default.nix
+++ b/pkgs/development/python-modules/fastprogress/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastprogress";
-  version = "1.1.6";
+  version = "1.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastprogress";
     tag = finalAttrs.version;
-    hash = "sha256-KQ8CYS+SSTve905k695w3TjCFBdWxGR3PqDsYTV8b4k=";
+    hash = "sha256-Hs0XYNz0WeGVG5Evb1bJlfwquk9bVrYESOO6rZCCBAk=";
   };
 
   build-system = [ setuptools ];
