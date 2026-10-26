From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gguf: 11707 -> 13551
Date: Mon, 26 Oct 2026 04:32:21 +0000
Message-ID: <579079.patch.01762cd6973a@nixpkgs.nixlore.dev>
In-Reply-To: <579079@nixpkgs.nixlore.dev>
References: <579079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579079/commits/01762cd6973a3ea8d2de3dfdcb4895df50e742fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index 6bb40a456ac3..d7f20cc2859a 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gguf";
-  version = "11707";
+  version = "13551";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-OT3cnd8y8fTDdHTnCpNNA4PaMkbYZmh/p+XtsyMQwGo=";
+    hash = "sha256-0y8DalweRF7kE2gaew+54sf6liUwBZv0U8vrBL3xwSA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/gguf-py";
