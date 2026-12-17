From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitypes: 1.1.0 -> 1.2.0.dev1
Date: Thu, 17 Dec 2026 17:54:45 +0000
Message-ID: <603865.patch.d84646f31a8a@nixpkgs.nixlore.dev>
In-Reply-To: <603865@nixpkgs.nixlore.dev>
References: <603865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603865/commits/d84646f31a8ac662364b943928df5cdd9b6935a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nitypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitypes/default.nix b/pkgs/development/python-modules/nitypes/default.nix
index c9b393cfe706..6f8aadf473e6 100644
--- a/pkgs/development/python-modules/nitypes/default.nix
+++ b/pkgs/development/python-modules/nitypes/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nitypes";
-  version = "1.1.0";
+  version = "1.2.0.dev1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ni";
     repo = "nitypes-python";
     tag = finalAttrs.version;
-    hash = "sha256-gUHu5Bp9qJGX3gTRVmE5J/86zpcSrlypKBkan9LZY2s=";
+    hash = "sha256-EixixPzyfjUdgJsEzLc0/NQhLeLUHA/52HCwJJ9r04g=";
   };
 
   build-system = [
