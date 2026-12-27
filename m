From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta44 -> 4.0.0.beta45
Date: Sun, 27 Dec 2026 23:28:13 +0000
Message-ID: <608268.patch.97ae9cb22f39@nixpkgs.nixlore.dev>
In-Reply-To: <608268@nixpkgs.nixlore.dev>
References: <608268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608268/commits/97ae9cb22f394c67b42fad67de32b7f1696165aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/flash-attention/compare/fa4-v4.0.0.beta44...fa4-v4.0.0.beta45

Changelog: https://github.com/Dao-AILab/flash-attention/releases/tag/fa4-v4.0.0.beta45
---
 pkgs/development/python-modules/flash-attn-4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index 050f442857f6..422397c64dce 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,14 +21,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta44";
+  version = "4.0.0.beta45";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
     tag = "fa4-v${finalAttrs.version}";
-    hash = "sha256-65O63yLzqv7eA+kyLPYxDPadGxUWJlvoLkspau+w46k=";
+    hash = "sha256-HKt4E+3bkIAabxpXVOxd15UAAXrjK+CXhRL74hqSjrw=";
   };
 
   # FA4 is a separate distribution shipped under flash_attn/cute/ with its own pyproject.toml.
