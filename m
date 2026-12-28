From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.qdrant-client: 1.20.1 -> 1.21.0
Date: Mon, 28 Dec 2026 00:55:32 +0000
Message-ID: <608285.patch.35a4ff52af85@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/35a4ff52af857b552f305a36948553f0f8ed94e5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qdrant-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index e19ed8ee272b..ed4bddf7611a 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "qdrant-client";
-  version = "1.20.1";
+  version = "1.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "qdrant-client";
     tag = "v${version}";
-    hash = "sha256-8N6v//bS5SbY3D9kEriLhBYbPbJVqBn2IHNR9IYn/J8=";
+    hash = "sha256-jg7Vm/kTTz0jYMiSCUP7NqobncldLWj0B2R3jkIJ7ow=";
   };
 
   build-system = [ poetry-core ];
