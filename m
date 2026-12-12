From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.xmltodict: 1.0.5 -> 1.1.1
Date: Sat, 12 Dec 2026 15:20:34 +0000
Message-ID: <601400.patch.bdb4e3b333a6@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/bdb4e3b333a67f6f4bc88053605db47e37a243f8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152034.30ROM1kTYxXI6zdXAAebvFcfCcWkvcnFXYid52t1CiM@z>

Diff: https://github.com/martinblech/xmltodict/compare/v1.0.5...v1.1.1

Changelog: https://github.com/martinblech/xmltodict/blob/v1.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/xmltodict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xmltodict/default.nix b/pkgs/development/python-modules/xmltodict/default.nix
index 997281ec08fd..43c4c0050d35 100644
--- a/pkgs/development/python-modules/xmltodict/default.nix
+++ b/pkgs/development/python-modules/xmltodict/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xmltodict";
-  version = "1.0.5";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martinblech";
     repo = "xmltodict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZUkmRjbQ7+bmJqg3yNqvTW+RJcIJ8kMTDPuT13LRSwg=";
+    hash = "sha256-5BPk3kP+JAGq0NxFq57+J6pqVUd8Vf7gUiVKTv3W4W8=";
   };
 
   build-system = [ setuptools ];
