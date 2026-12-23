From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dicomweb-client: 0.61.2 -> 0.62.0
Date: Wed, 23 Dec 2026 12:16:13 +0000
Message-ID: <606385.patch.3a1d905ba9cd@nixpkgs.nixlore.dev>
In-Reply-To: <606385@nixpkgs.nixlore.dev>
References: <606385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606385/commits/3a1d905ba9cd63bca11e2ba77f77bae5fe077688
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dicomweb-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dicomweb-client/default.nix b/pkgs/development/python-modules/dicomweb-client/default.nix
index 97aef53b8737..51427e3f731d 100644
--- a/pkgs/development/python-modules/dicomweb-client/default.nix
+++ b/pkgs/development/python-modules/dicomweb-client/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dicomweb-client";
-  version = "0.61.2";
+  version = "0.62.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ImagingDataCommons";
     repo = "dicomweb-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zFOnj8rzr2MUqcRFv9j7gXQHi9I7HwCmS1oNOKIkS5k=";
+    hash = "sha256-ZwaWQF9c+xZEII0ARypJ6Mp3cqtZImhfQKobdoRzIsk=";
   };
 
   patches = [
