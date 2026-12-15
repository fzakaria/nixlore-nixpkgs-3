From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qdrant-client: 1.20.0 -> 1.20.1
Date: Tue, 15 Dec 2026 18:30:43 +0000
Message-ID: <602896.patch.51cb6f40d32b@nixpkgs.nixlore.dev>
In-Reply-To: <602896@nixpkgs.nixlore.dev>
References: <602896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602896/commits/51cb6f40d32b0296588268531ace9900a1c8f637
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qdrant-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index 9bec987108dd..e19ed8ee272b 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "qdrant-client";
-  version = "1.20.0";
+  version = "1.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "qdrant-client";
     tag = "v${version}";
-    hash = "sha256-JJW7Qgbx8hNMRBRt2+eTc56BnhEvO5wXr+MaGLfx2ds=";
+    hash = "sha256-8N6v//bS5SbY3D9kEriLhBYbPbJVqBn2IHNR9IYn/J8=";
   };
 
   build-system = [ poetry-core ];
