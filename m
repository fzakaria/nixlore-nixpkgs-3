From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odl-renderer: 0.5.14 -> 0.5.18
Date: Fri, 09 Oct 2026 08:24:45 +0000
Message-ID: <572047.patch.df68087d1f71@nixpkgs.nixlore.dev>
In-Reply-To: <572047@nixpkgs.nixlore.dev>
References: <572047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572047/commits/df68087d1f71cdb1bea933f0d1fb14181e03282f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odl-renderer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odl-renderer/default.nix b/pkgs/development/python-modules/odl-renderer/default.nix
index 982a3a002920..50c89ca1fe2c 100644
--- a/pkgs/development/python-modules/odl-renderer/default.nix
+++ b/pkgs/development/python-modules/odl-renderer/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "odl-renderer";
-  version = "0.5.14";
+  version = "0.5.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "odl-renderer";
     tag = "odl-renderer-v${finalAttrs.version}";
-    hash = "sha256-Jr3d9yznoLMDpxIowb5cojcpLJrgZL35IJV6e4+1kLM=";
+    hash = "sha256-Rs5F3l/3DynniTBj+/1BCrC/2BlzgCHM2cLIJJFeHjs=";
   };
 
   build-system = [
