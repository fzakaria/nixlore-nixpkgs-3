From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.garminconnect: 0.3.22 -> 0.3.23
Date: Thu, 31 Dec 2026 15:08:35 +0000
Message-ID: <609859.patch.0742b01e5a22@nixpkgs.nixlore.dev>
In-Reply-To: <609859@nixpkgs.nixlore.dev>
References: <609859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609859/commits/0742b01e5a22130f4041479faad3803000047527
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/python-garminconnect/compare/0.3.22...0.3.23

Changelog: https://github.com/cyberjunky/python-garminconnect/releases/tag/0.3.23
---
 pkgs/development/python-modules/garminconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index f13946070e11..17ab2460c3e1 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "garminconnect";
-  version = "0.3.22";
+  version = "0.3.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-garminconnect";
     tag = finalAttrs.version;
-    hash = "sha256-IWWs7RZ/svSIXi/aRRwrNZxbqVFq6NS1e//s55DZxZU=";
+    hash = "sha256-FdnZHvkfTih32N+QW8R6wIM87pZZ+YJdYI/t2f2HlFA=";
   };
 
   build-system = [ pdm-backend ];
