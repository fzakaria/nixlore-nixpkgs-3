From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reactivex: 6.1.2 -> 6.2.0
Date: Tue, 29 Dec 2026 21:47:44 +0000
Message-ID: <609148.patch.0d0aae908a62@nixpkgs.nixlore.dev>
In-Reply-To: <609148@nixpkgs.nixlore.dev>
References: <609148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609148/commits/0d0aae908a62a755c620ef7396084d31f96f53c0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ReactiveX/RxPY/compare/v6.1.2...v6.2.0

Changelog: https://github.com/ReactiveX/RxPY/releases/tag/v6.2.0
---
 pkgs/development/python-modules/reactivex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index 580a32a160c1..240197fa892a 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reactivex";
-  version = "6.1.2";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "RxPY";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S4+VVI3eq+vIhwcDBg8C6vGVkFQkaUOE8FPAAhoZUFA=";
+    hash = "sha256-a4DnVFSVpYpEpKfv4TqicE3pKjft7CvPzvxGHoDLT+g=";
   };
 
   build-system = [ hatchling ];
