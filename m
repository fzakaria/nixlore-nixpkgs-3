From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.templateflow: 25.1.2 -> 26.0.0
Date: Tue, 22 Dec 2026 22:41:20 +0000
Message-ID: <606183.patch.5dcd9a34b931@nixpkgs.nixlore.dev>
In-Reply-To: <606183@nixpkgs.nixlore.dev>
References: <606183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606183/commits/5dcd9a34b931f400318712e675ce3db96bf88f6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/templateflow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/templateflow/default.nix b/pkgs/development/python-modules/templateflow/default.nix
index 1917b44e7f8d..a99617c88dd9 100644
--- a/pkgs/development/python-modules/templateflow/default.nix
+++ b/pkgs/development/python-modules/templateflow/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "templateflow";
-  version = "25.1.2";
+  version = "26.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "templateflow";
     repo = "python-client";
     tag = finalAttrs.version;
-    hash = "sha256-fpmpTvA0Q6VvXkTlALbzZl+fy4oJmnUF/WYzr2CFkFg=";
+    hash = "sha256-K9EraENcn5/Y5m7jO43wR/WUN4JfYZsOP/mYGjFMVaA=";
   };
 
   build-system = [
