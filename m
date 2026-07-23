From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-philipsjs: 3.3.4 -> 3.3.1
Date: Thu, 23 Jul 2026 23:49:29 +0000
Message-ID: <545073.patch.38c5f77fa7a2@nixpkgs.nixlore.dev>
In-Reply-To: <545073@nixpkgs.nixlore.dev>
References: <545073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545073/commits/38c5f77fa7a228c016a93f799a6746c831e5d6a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-philipsjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-philipsjs/default.nix b/pkgs/development/python-modules/ha-philipsjs/default.nix
index 99624cd564cb..f5704bc6be0b 100644
--- a/pkgs/development/python-modules/ha-philipsjs/default.nix
+++ b/pkgs/development/python-modules/ha-philipsjs/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "ha-philipsjs";
-  version = "3.3.4"; # FIXME Can we check metadata again?
+  version = "3.3.1"; # FIXME Can we check metadata again?
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielperna84";
     repo = "ha-philipsjs";
     tag = version;
-    hash = "sha256-Ui15KtTpyfVTHmiHNVx/99qiUtKLZeyOOtAuQvfnU8k=";
+    hash = "sha256-xEio6SBwwGokDYLJw38FnH2ImDYqjAiOXerPmv+Oq10=";
   };
 
   build-system = [ setuptools ];
