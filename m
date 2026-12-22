From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidfuzz: 4.0.0 -> 4.0.1
Date: Tue, 22 Dec 2026 02:24:23 +0000
Message-ID: <605818.patch.9139cced8c7e@nixpkgs.nixlore.dev>
In-Reply-To: <605818@nixpkgs.nixlore.dev>
References: <605818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605818/commits/9139cced8c7e902dc547f65cad5e48a5ee45532b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222022423.OlWKUPaHHFyM5wc1wBoP5iTB7IEtxXHv9HuYG00JRHs@z>

Diff: https://github.com/rapidfuzz/RapidFuzz/compare/v4.0.0...v4.0.1

Changelog: https://github.com/rapidfuzz/RapidFuzz/blob/v4.0.1/CHANGELOG.rst
---
 pkgs/development/python-modules/rapidfuzz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index bd67a9279cf8..b4a0b424905f 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rapidfuzz";
-  version = "4.0.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "RapidFuzz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yJPfLS/BlPPEkG1bPLLaInMFd5m4Wc0YuicO4KeV/TM=";
+    hash = "sha256-ZofIos5Zy6STKgcLNpb5DQGFxTYG1SKF5xWwkGgEZM8=";
   };
 
   postPatch = ''
