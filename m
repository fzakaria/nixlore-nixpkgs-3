From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-xml: 2.22.0 -> 2.23.0
Date: Fri, 25 Dec 2026 18:31:05 +0000
Message-ID: <607332.patch.145054c5d555@nixpkgs.nixlore.dev>
In-Reply-To: <607332@nixpkgs.nixlore.dev>
References: <607332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607332/commits/145054c5d555d342426a6cc04b5d222f9e860701
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-xml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-xml/default.nix b/pkgs/development/python-modules/pydantic-xml/default.nix
index 145caacf51f3..065a68f3244d 100644
--- a/pkgs/development/python-modules/pydantic-xml/default.nix
+++ b/pkgs/development/python-modules/pydantic-xml/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydantic-xml";
-  version = "2.22.0";
+  version = "2.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dapper91";
     repo = "pydantic-xml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IrsuVeCOpuOTPonxgjdsclYDXpOOUhNHNSXQsjrIOKM=";
+    hash = "sha256-XXtShodi6qWKnvmgfUXS+D35sT6UpRxqtbSwq3sYlKM=";
   };
 
   build-system = [ poetry-core ];
