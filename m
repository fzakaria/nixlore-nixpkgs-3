From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gguf: 11707 -> 13897
Date: Mon, 26 Oct 2026 04:32:21 +0000
Message-ID: <579079.patch.66af1d7b20ce@nixpkgs.nixlore.dev>
In-Reply-To: <579079@nixpkgs.nixlore.dev>
References: <579079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579079/commits/66af1d7b20ce2637ba6a60af390527169795cbd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index 6bb40a456ac3..23dcd5fde6b8 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gguf";
-  version = "11707";
+  version = "13897";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-OT3cnd8y8fTDdHTnCpNNA4PaMkbYZmh/p+XtsyMQwGo=";
+    hash = "sha256-/2UrNUS/bzQOkpM8geW2IylCHqcoEcvEEUlkk9LEgQI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/gguf-py";
