From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyln-proto: 26.06.10 -> 26.12.1
Date: Thu, 17 Dec 2026 07:16:07 +0000
Message-ID: <603534.patch.656db0c7668a@nixpkgs.nixlore.dev>
In-Reply-To: <603534@nixpkgs.nixlore.dev>
References: <603534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603534/commits/656db0c7668aeb364b6d133ad6089b8ee00a45c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyln-proto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyln-proto/default.nix b/pkgs/development/python-modules/pyln-proto/default.nix
index d65f7267a3af..72df626c6e6c 100644
--- a/pkgs/development/python-modules/pyln-proto/default.nix
+++ b/pkgs/development/python-modules/pyln-proto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyln-proto";
-  version = "26.06.10";
+  version = "26.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ElementsProject";
     repo = "lightning";
     tag = "v${version}";
-    hash = "sha256-NMy7nr2xfP7JX2QY/zYvnxWQYtyhcb2uvqGljyTgYjM=";
+    hash = "sha256-Z7qZX7XeZLdU9l+QezibJm8bI5HImQFxMfGQT3SdTSc=";
   };
 
   postUnpack = ''
