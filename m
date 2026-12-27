From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.genai-prices: 0.3.0 -> 0.4.1
Date: Sun, 27 Dec 2026 15:57:47 +0000
Message-ID: <608112.patch.966e4ceeb4f6@nixpkgs.nixlore.dev>
In-Reply-To: <608112@nixpkgs.nixlore.dev>
References: <608112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608112/commits/966e4ceeb4f6dd18bf6685eb196111dafb3bc1f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/genai-prices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/genai-prices/default.nix b/pkgs/development/python-modules/genai-prices/default.nix
index e21c922f7343..00c675f3146c 100644
--- a/pkgs/development/python-modules/genai-prices/default.nix
+++ b/pkgs/development/python-modules/genai-prices/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "genai-prices";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "genai-prices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yMfNdSlhTiLy2eUsYKMZ5tP+1RuckOytW53v3mWS9JM=";
+    hash = "sha256-Yksq+Cmz4Ej8zgvDgAuKxwId0VcOvuVXmOujNxO3fNg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
