From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zeversolar: 0.4.0 -> 0.5.0
Date: Tue, 29 Dec 2026 21:47:34 +0000
Message-ID: <609147.patch.5c6e11c61482@nixpkgs.nixlore.dev>
In-Reply-To: <609147@nixpkgs.nixlore.dev>
References: <609147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609147/commits/5c6e11c61482d4af82ed2707dfcead31f292a618
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kvanzuijlen/zeversolar/compare/0.4.0...0.5.0

Changelog: https://github.com/kvanzuijlen/zeversolar/releases/tag/0.5.0
---
 pkgs/development/python-modules/zeversolar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeversolar/default.nix b/pkgs/development/python-modules/zeversolar/default.nix
index b82e0faff849..a92dfcf4373f 100644
--- a/pkgs/development/python-modules/zeversolar/default.nix
+++ b/pkgs/development/python-modules/zeversolar/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zeversolar";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kvanzuijlen";
     repo = "zeversolar";
     tag = finalAttrs.version;
-    hash = "sha256-6hAvZL4PbtuFnDXRrVeYuylR9SIZ9B46CA0Ms/w4Y24=";
+    hash = "sha256-O3TlFrPyjmly7oZMhIlXtSxTt5dj26/k4ld7pqON6tE=";
   };
 
   build-system = [ poetry-core ];
