From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ct3: 3.4.0.post5 -> 3.5.0a2
Date: Thu, 31 Dec 2026 18:34:03 +0000
Message-ID: <609916.patch.232e41dc0e62@nixpkgs.nixlore.dev>
In-Reply-To: <609916@nixpkgs.nixlore.dev>
References: <609916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609916/commits/232e41dc0e62d89a295297e312841d36b8f77b67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ct3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ct3/default.nix b/pkgs/development/python-modules/ct3/default.nix
index 14fa50b9338f..f415d0cbbec6 100644
--- a/pkgs/development/python-modules/ct3/default.nix
+++ b/pkgs/development/python-modules/ct3/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ct3";
-  version = "3.4.0.post5";
+  version = "3.5.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CheetahTemplate3";
     repo = "cheetah3";
     tag = finalAttrs.version;
-    hash = "sha256-qWV6ncSe4JbGZD7sLc/kEXY1pUM1II24UgsS/zX872Y=";
+    hash = "sha256-3738GYIf9cEBfuXyQvvWdP5vLUm6JqmRtGo1Tekjno0=";
   };
 
   build-system = [ setuptools ];
