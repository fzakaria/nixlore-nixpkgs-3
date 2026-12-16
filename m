From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/80] python3Packages.pyjvcprojector: 2.1.2 -> 2.2.1
Date: Wed, 16 Dec 2026 21:30:54 +0000
Message-ID: <603416.patch.cb1103dbd8c3@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/cb1103dbd8c3c955c5aebbf5e13e459e6d25aa8e
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjvcprojector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjvcprojector/default.nix b/pkgs/development/python-modules/pyjvcprojector/default.nix
index 4f80a97a6e36..fe841b71c2cc 100644
--- a/pkgs/development/python-modules/pyjvcprojector/default.nix
+++ b/pkgs/development/python-modules/pyjvcprojector/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyjvcprojector";
-  version = "2.1.2";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SteveEasley";
     repo = "pyjvcprojector";
     tag = "v${version}";
-    hash = "sha256-fCQtfGRgEpvUvx+NcqvwpgMdwKIfS7GKSJvlEwjCgmk=";
+    hash = "sha256-FPxuavpw/Lvss1hlWFIlmguOpWQYohLT6pt1IJcXag0=";
   };
 
   postPatch = ''
