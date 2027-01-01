From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pylookyloo: 1.43.2 -> 1.43.3
Date: Fri, 01 Jan 2027 15:58:46 +0000
Message-ID: <610201.patch.78856e59b35a@nixpkgs.nixlore.dev>
In-Reply-To: <610201@nixpkgs.nixlore.dev>
References: <610201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610201/commits/78856e59b35a08de79b14b63563655a27506cb9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lookyloo/PyLookyloo/compare/v1.43.2...v1.43.3

Changelog: https://github.com/Lookyloo/PyLookyloo/releases/tag/v1.43.3
---
 pkgs/development/python-modules/pylookyloo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
index a9598fc71cc2..618a0ac83b0d 100644
--- a/pkgs/development/python-modules/pylookyloo/default.nix
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylookyloo";
-  version = "1.43.2";
+  version = "1.43.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PyLookyloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nrdo9QW/ewigVtudhmud2XUgiHqsoz7VqTGU6jQ+AJQ=";
+    hash = "sha256-FbO0M5V2/DIcdNRV9Izj9Y9NBbyI8Mojix86h8B17zQ=";
   };
 
   build-system = [ poetry-core ];
