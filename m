From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tsfresh: 0.21.2 -> 0.22.0
Date: Sat, 26 Dec 2026 21:04:04 +0000
Message-ID: <607769.patch.a7059a0d3ed5@nixpkgs.nixlore.dev>
In-Reply-To: <607769@nixpkgs.nixlore.dev>
References: <607769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607769/commits/a7059a0d3ed5e0f223baca45c5f5d50e73f57423
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226210404.TJIbbPNS6qlYEtq6Q0otQCcMyQw6Byrft13KVAD7u78@z>

---
 pkgs/development/python-modules/tsfresh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
index 52fbd4235f6f..a621bed5fa88 100644
--- a/pkgs/development/python-modules/tsfresh/default.nix
+++ b/pkgs/development/python-modules/tsfresh/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tsfresh";
-  version = "0.21.2";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blue-yonder";
     repo = "tsfresh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rOEzcAQ2kiskHsFezPee+GNI0IuuZomqtMB6ev0uop8=";
+    hash = "sha256-PEDV6wzeyNeoNLO5rTX/5aFp9tOsMCA9skZM4xrpOTY=";
   };
 
   patches = [
