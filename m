From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vulners: 4.6.1 -> 4.7.0
Date: Mon, 21 Dec 2026 23:54:35 +0000
Message-ID: <605772.patch.6ec58b110423@nixpkgs.nixlore.dev>
In-Reply-To: <605772@nixpkgs.nixlore.dev>
References: <605772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605772/commits/6ec58b11042312653f674b5f7dab738a1e14bb8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vulners/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vulners/default.nix b/pkgs/development/python-modules/vulners/default.nix
index 96f98fb0aef7..404c9fb6debf 100644
--- a/pkgs/development/python-modules/vulners/default.nix
+++ b/pkgs/development/python-modules/vulners/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vulners";
-  version = "4.6.1";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vulnersCom";
     repo = "api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Ntv7mTAR2AGyXYDTrwXQfLkLGOrEtshWR+CppI2acg=";
+    hash = "sha256-2KIPpxRYtKHFKia91G/EIcz9/Mu08fTqM6omgyP244U=";
   };
 
   postPatch = ''
