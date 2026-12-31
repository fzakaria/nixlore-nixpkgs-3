From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.thinqconnect: 1.0.15 -> 1.0.16
Date: Thu, 31 Dec 2026 13:29:28 +0000
Message-ID: <609830.patch.3058b88dc87c@nixpkgs.nixlore.dev>
In-Reply-To: <609830@nixpkgs.nixlore.dev>
References: <609830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609830/commits/3058b88dc87ccf6ee8b89d65a8ea61f6a1a491c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thinq-connect/pythinqconnect/compare/1.0.15...1.0.16

Changelog: https://github.com/thinq-connect/pythinqconnect/blob/1.0.16/RELEASE_NOTES.md
---
 pkgs/development/python-modules/thinqconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/thinqconnect/default.nix b/pkgs/development/python-modules/thinqconnect/default.nix
index 423b7e1946d6..7a1c1563574f 100644
--- a/pkgs/development/python-modules/thinqconnect/default.nix
+++ b/pkgs/development/python-modules/thinqconnect/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "thinqconnect";
-  version = "1.0.15";
+  version = "1.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thinq-connect";
     repo = "pythinqconnect";
     tag = version;
-    hash = "sha256-ptuQ2A6Au1ne0QvkXdiwXzrb0DDoyEvymGo3I1FjoQg=";
+    hash = "sha256-nynlG86Wgqjz+z0+XaogTR7HFuSDknz8EAkK0E+87Ws=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
