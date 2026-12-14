From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libvalkey: 4.1.0 -> 4.2.1
Date: Mon, 14 Dec 2026 18:56:10 +0000
Message-ID: <602428.patch.b03656dfdfa5@nixpkgs.nixlore.dev>
In-Reply-To: <602428@nixpkgs.nixlore.dev>
References: <602428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602428/commits/b03656dfdfa55b7882df49017c2f907d5c64fcd4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/valkey-io/libvalkey-py/releases/tag/v4.2.1

diff: https://github.com/valkey-io/libvalkey-py/compare/v4.1.0...v4.2.1
---
 pkgs/development/python-modules/libvalkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libvalkey/default.nix b/pkgs/development/python-modules/libvalkey/default.nix
index 20ccf0cbfa98..ec2c9a233742 100644
--- a/pkgs/development/python-modules/libvalkey/default.nix
+++ b/pkgs/development/python-modules/libvalkey/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "libvalkey";
-  version = "4.1.0";
+  version = "4.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     repo = "libvalkey-py";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-L8qbJxMbYL/0fujzm5aRQAD/gm8UO8USgiwsLeMs6Ag=";
+    hash = "sha256-stIm8+RN/qO2NB9QQg4jw6zMvpwGwg9DN5VKIoRzbrg=";
   };
 
   build-system = [ setuptools ];
