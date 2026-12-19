From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchmd-net: 3.1.0 -> 3.1.1
Date: Sat, 19 Dec 2026 22:47:16 +0000
Message-ID: <604834.patch.821b3f3f769e@nixpkgs.nixlore.dev>
In-Reply-To: <604834@nixpkgs.nixlore.dev>
References: <604834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604834/commits/821b3f3f769e370d4c760e3ac3d689ed5bb3e131
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchmd-net/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchmd-net/default.nix b/pkgs/development/python-modules/torchmd-net/default.nix
index 5d68e4300287..7167bc179191 100644
--- a/pkgs/development/python-modules/torchmd-net/default.nix
+++ b/pkgs/development/python-modules/torchmd-net/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchmd-net";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "torchmd";
     repo = "torchmd-net";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YfD9W7EFgDfFEnGPW3WCOQ1kcNCTX+hUgwBU+9F2OmI=";
+    hash = "sha256-aa1H19JqPzjrg7Vao09nWZ02W7PNZAFsH20tVBnHTc4=";
   };
 
   build-system = [
