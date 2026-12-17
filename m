From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyyaml: 6.0.4 -> 6.0.5
Date: Thu, 17 Dec 2026 22:10:31 +0000
Message-ID: <603964.patch.6537d6382200@nixpkgs.nixlore.dev>
In-Reply-To: <603964@nixpkgs.nixlore.dev>
References: <603964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603964/commits/6537d6382200b3b6284366bbd920e70de05273ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yaml/pyyaml/compare/6.0.4...6.0.5

Changelog: https://github.com/yaml/pyyaml/blob/refs/tags/6.0.5/CHANGES
(cherry picked from commit 17c7a91fb0f1096c912245df10e3f01c2a68f9c8)
---
 pkgs/development/python-modules/pyyaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index bbedc21c3a47..a10d391de788 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyyaml";
-  version = "6.0.4";
+  version = "6.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "pyyaml";
     tag = version;
-    hash = "sha256-7EKChsoRuDFyTlemqBNorX6IgoY4wD5n/4QzEMatL1o=";
+    hash = "sha256-HOc6K4EXLW+v8pStka4y8s5XcLX1YdzRzgYbfg4Z92M=";
   };
 
   build-system = [
