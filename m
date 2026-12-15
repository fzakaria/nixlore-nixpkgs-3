From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cpyparsing: 2.4.7.2.4.4 -> 2.4.7.2.4.9
Date: Tue, 15 Dec 2026 19:38:23 +0000
Message-ID: <602917.patch.c431cda8153e@nixpkgs.nixlore.dev>
In-Reply-To: <602917@nixpkgs.nixlore.dev>
References: <602917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602917/commits/c431cda8153ee7d191cb76999a7898df0c6be857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpyparsing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
index c02c51f1f3e7..deff18ac5c26 100644
--- a/pkgs/development/python-modules/cpyparsing/default.nix
+++ b/pkgs/development/python-modules/cpyparsing/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "cpyparsing";
-  version = "2.4.7.2.4.4";
+  version = "2.4.7.2.4.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NymuetfjYzg1NjjNlHWAslAQ92RsqLjo1fXFZXceSsc=";
+    hash = "sha256-U6Az3vPdVx31fwoJYIPGPqUK2tetUP/DDdYpMz/47hQ=";
   };
 
   nativeBuildInputs = [
