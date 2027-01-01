From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomisc: 18.0.54 -> 18.0.59
Date: Fri, 01 Jan 2027 15:38:07 +0000
Message-ID: <610196.patch.8bd636064e74@nixpkgs.nixlore.dev>
In-Reply-To: <610196@nixpkgs.nixlore.dev>
References: <610196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610196/commits/8bd636064e742a8114e519fcc18dd8f344eecbe5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aiokitchen/aiomisc/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/aiomisc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomisc/default.nix b/pkgs/development/python-modules/aiomisc/default.nix
index 53c61aaa3780..958e755b3c3b 100644
--- a/pkgs/development/python-modules/aiomisc/default.nix
+++ b/pkgs/development/python-modules/aiomisc/default.nix
@@ -22,12 +22,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomisc";
-  version = "18.0.54";
+  version = "18.0.59";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-B/0HoVOwChXnNFauXp7VIo6UE0aP744EVqwJZUeGkWw=";
+    hash = "sha256-o5UAEnXPTSVV5JwC1vPWu1hF9VbndXmxcuSYDRYMuuc=";
   };
 
   build-system = [
