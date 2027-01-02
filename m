From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.py-nightscout: 1.3.3 -> 1.3.4
Date: Sat, 02 Jan 2027 05:24:49 +0000
Message-ID: <610441.patch.775809447c0e@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/775809447c0e456bcc16a17b2e93def9423f0a7e
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-nightscout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-nightscout/default.nix b/pkgs/development/python-modules/py-nightscout/default.nix
index 9de0447345fa..311b7fd76d0d 100644
--- a/pkgs/development/python-modules/py-nightscout/default.nix
+++ b/pkgs/development/python-modules/py-nightscout/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "py-nightscout";
-  version = "1.3.3";
+  version = "1.3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "marciogranzotto";
     repo = "py-nightscout";
     rev = "v${version}";
-    hash = "sha256-s5gOyTJSx/0gUOtRrGQ1PfiNIsJVVmwPGBX2zEetVE8=";
+    hash = "sha256-byjGTQ6fTeTNTmat8YwMUljV2NPqHJgjMMwUQkxXMQs=";
   };
 
   propagatedBuildInputs = [
