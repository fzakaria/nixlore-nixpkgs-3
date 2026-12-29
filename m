From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-yate: 0.5.1 -> 0.5.2
Date: Tue, 29 Dec 2026 02:31:31 +0000
Message-ID: <608781.patch.3021cd6eb265@nixpkgs.nixlore.dev>
In-Reply-To: <608781@nixpkgs.nixlore.dev>
References: <608781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608781/commits/3021cd6eb26566450cb72145f533e3312a998f6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-yate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-yate/default.nix b/pkgs/development/python-modules/python-yate/default.nix
index 29b915382cd6..a1a219a13caa 100644
--- a/pkgs/development/python-modules/python-yate/default.nix
+++ b/pkgs/development/python-modules/python-yate/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-yate";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eventphone";
     repo = "python-yate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j+n3DwzCs4G6Ee9opnRopqTx528Uwcw+OIF8MFY8+5Q=";
+    hash = "sha256-QA3U0Vz6ZZyjfY/ok9W7Mz/TaBSDeeCMakuLzRWMT6g=";
   };
 
   build-system = [
