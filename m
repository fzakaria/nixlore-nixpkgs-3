From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocsv: 1.4.2 -> 1.4.3
Date: Wed, 30 Dec 2026 01:30:09 +0000
Message-ID: <609230.patch.341f5c4bdc3b@nixpkgs.nixlore.dev>
In-Reply-To: <609230@nixpkgs.nixlore.dev>
References: <609230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609230/commits/341f5c4bdc3b456e87a6c90a057b6af0090ede2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiocsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiocsv/default.nix b/pkgs/development/python-modules/aiocsv/default.nix
index 6273c5589df3..1150cbea182c 100644
--- a/pkgs/development/python-modules/aiocsv/default.nix
+++ b/pkgs/development/python-modules/aiocsv/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocsv";
-  version = "1.4.2";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MKuranowski";
     repo = "aiocsv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WSEVmrMSc0QD4BkEtGblxCPV7SZRk31UcSoM+XAl1DM=";
+    hash = "sha256-J9422cC0HW4yMlWR4CgonKb5vuWSTNRyXYGk5pxw+BU=";
   };
 
   build-system = [
