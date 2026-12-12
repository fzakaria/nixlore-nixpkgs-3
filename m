From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.idna: 3.20 -> 3.21
Date: Sat, 12 Dec 2026 15:19:43 +0000
Message-ID: <601400.patch.9973c9bca13b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/9973c9bca13bbb948563847d22964018143f8eff
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151943.PBpDcXqCEWgWYD3Yo8Z7hBvRnDFftrTGSmJkP-C4gdc@z>

Diff: https://github.com/kjd/idna/compare/v3.20...v3.21

Changelog: https://github.com/kjd/idna/blob/v3.21/HISTORY.md
---
 pkgs/development/python-modules/idna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index 6f665a2b3a67..e1faebaf473b 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "idna";
-  version = "3.20";
+  version = "3.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kjd";
     repo = "idna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RLwFtWOxsf0s1DI5sdwYY/DuXbhyADqAbp0arREIc30=";
+    hash = "sha256-gv9O1tdyY9u0+bLqdMPdeMJhO2iw+4vwZbaQAk9EBxI=";
   };
 
   build-system = [ flit-core ];
