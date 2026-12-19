From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta43 -> 4.0.0.beta44
Date: Sat, 19 Dec 2026 14:51:31 +0000
Message-ID: <604688.patch.b1668f7ddb3a@nixpkgs.nixlore.dev>
In-Reply-To: <604688@nixpkgs.nixlore.dev>
References: <604688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604688/commits/b1668f7ddb3a1b8ce030acc21ec1efb380d977ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flash-attn-4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index 9b4d9f5afb24..050f442857f6 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,14 +21,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta43";
+  version = "4.0.0.beta44";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
     tag = "fa4-v${finalAttrs.version}";
-    hash = "sha256-M4zj45f6r1dMhkBeCdKyAekmebsEURJUzOT/iWzgDZA=";
+    hash = "sha256-65O63yLzqv7eA+kyLPYxDPadGxUWJlvoLkspau+w46k=";
   };
 
   # FA4 is a separate distribution shipped under flash_attn/cute/ with its own pyproject.toml.
