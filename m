From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.bump-my-version: 1.8.1 -> 1.8.4
Date: Thu, 26 Nov 2026 14:40:47 +0000
Message-ID: <593662.patch.4ce0431b8af5@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/4ce0431b8af5a5951b49b3193aa501aa102b0c24
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144047.cMSq-oAWbtyGLz378yhjafRvxHIrBoM0jvvNcXQcmu8@z>

---
 pkgs/development/python-modules/bump-my-version/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 81f5de5adb74..1cd84b2102eb 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.8.1";
+  version = "1.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-mqliODDEr7SYZCyDyYBV0skSrYnYVynSXmqBzOG6Fs0=";
+    hash = "sha256-AmnVuLtW1XEAItHlQK9umY1rYpK2B4TUJEZanBp2SSc=";
   };
 
   build-system = [
