From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/80] python3Packages.icalendar-searcher: 1.3.0 -> 1.4.0
Date: Wed, 16 Dec 2026 21:30:21 +0000
Message-ID: <603416.patch.630d7853b0dd@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/630d7853b0dde2270ff4f86c1ad0a31d47870754
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCalendar/icalendar-searcher/compare/v1.3.0...v1.4.0

Changelog: https://github.com/PyCalendar/icalendar-searcher/blob/v1.4.0/CHANGELOG.md
---
 .../development/python-modules/icalendar-searcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar-searcher/default.nix b/pkgs/development/python-modules/icalendar-searcher/default.nix
index 459ac31a3106..a12552f6bfd3 100644
--- a/pkgs/development/python-modules/icalendar-searcher/default.nix
+++ b/pkgs/development/python-modules/icalendar-searcher/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "icalendar-searcher";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCalendar";
     repo = "icalendar-searcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FNrc+SQar8vftn2zGtMtQW5Tb9KwELSozt8oO4ogxn0=";
+    hash = "sha256-p43szMDlLYrfg61yIfor3bAKubNj6HPHIlqoF1v2lM8=";
   };
 
   build-system = [
