From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-smarttub: 0.0.48 -> 0.0.51
Date: Thu, 17 Dec 2026 07:38:26 +0000
Message-ID: <603554.patch.de7a0e447372@nixpkgs.nixlore.dev>
In-Reply-To: <603554@nixpkgs.nixlore.dev>
References: <603554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603554/commits/de7a0e447372aea25292ba791e9cb853e1de20bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mdz/python-smarttub/compare/v0.0.48...v0.0.51

Changelog: https://github.com/mdz/python-smarttub/releases/tag/v0.0.51
---
 pkgs/development/python-modules/python-smarttub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index f705b32a1940..cf3cbd1b627f 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-smarttub";
-  version = "0.0.48";
+  version = "0.0.51";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdz";
     repo = "python-smarttub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+iaRZO4jPpVnE8Tj8SwjMUXS3xB7vd/ztRYNE2B48Ro=";
+    hash = "sha256-/g6uiVd6HgJuJQhBchEFY61Ymcg+MqLxTlTTUIonV4E=";
   };
 
   build-system = [
