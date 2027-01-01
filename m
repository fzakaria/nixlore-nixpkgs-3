From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: 8.4.51 -> 8.4.271
Date: Fri, 01 Jan 2027 00:23:59 +0000
Message-ID: <609992.patch.06b50e92bfce@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992/commits/06b50e92bfcebe4532a8f09bf33b51a06fe90d4c
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ultralytics/ultralytics/compare/v8.4.51...v8.4.271

Changelog: https://github.com/ultralytics/ultralytics/releases/tag/v8.4.271
---
 pkgs/development/python-modules/ultralytics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 35ddc003b47e..532fa872f87d 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ultralytics";
-  version = "8.4.51";
+  version = "8.4.271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "ultralytics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vaedx45NlFi2RbrQj16M0bAWuSz+ZlVL8Ivykp54mQU=";
+    hash = "sha256-UonRFfaaGqu9kOwJO7VvvKQvdR2/ec2iOAnP0PIODoI=";
   };
 
   postPatch = ''
