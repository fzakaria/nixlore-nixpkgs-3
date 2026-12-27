From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: 2.77.0 -> 2.79.0
Date: Sun, 27 Dec 2026 12:10:36 +0000
Message-ID: <608023.patch.64462c793d0d@nixpkgs.nixlore.dev>
In-Reply-To: <608023@nixpkgs.nixlore.dev>
References: <608023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608023/commits/64462c793d0d9b604ff6762a506b98446652fe94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/beam/compare/v2.77.0...v2.79.0

Changelog: https://github.com/apache/beam/blob/v2.79.0/CHANGES.md
---
 pkgs/development/python-modules/apache-beam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 58d9e503ce28..240332e0ced5 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -66,14 +66,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-beam";
-  version = "2.77.0";
+  version = "2.79.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "beam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JaIMkMLXfkst8HZs4fFUgRBDZ2YzyyfZd/wrgDkjp3A=";
+    hash = "sha256-yPPWOEb3qF/cCdz6lI/YslSJJe1SY4fSrNwa15jGQhM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdks/python";
