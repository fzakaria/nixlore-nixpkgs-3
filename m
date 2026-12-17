From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icalendar: 7.3.2 -> 7.3.3
Date: Thu, 17 Dec 2026 08:48:41 +0000
Message-ID: <603590.patch.6792dc36a887@nixpkgs.nixlore.dev>
In-Reply-To: <603590@nixpkgs.nixlore.dev>
References: <603590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603590/commits/6792dc36a88792e54b8c4138e8329879416499c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icalendar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
index 8de894795688..1c4fee78e295 100644
--- a/pkgs/development/python-modules/icalendar/default.nix
+++ b/pkgs/development/python-modules/icalendar/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "icalendar";
-  version = "7.3.2";
+  version = "7.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCalendar";
     repo = "icalendar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6fvSrE1P4wMT8eJH5I7rcE3P7tGlBVNHaYwfvCPEJ6c=";
+    hash = "sha256-c0dpWdeJoCYSVeQZEnZEFuAC/nAWTY3b3b0zkopSi/U=";
   };
 
   patches = [
