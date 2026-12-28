From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] gitbeaker-cli: 44.1.10 -> 44.2.1
Date: Mon, 28 Dec 2026 00:55:00 +0000
Message-ID: <608285.patch.e2275fbd813e@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/e2275fbd813e354f8dae6636baa328e97e92538e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbeaker-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
index 482dbfc69564..0da7c3ed85c6 100644
--- a/pkgs/by-name/gi/gitbeaker-cli/package.nix
+++ b/pkgs/by-name/gi/gitbeaker-cli/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitbeaker-cli";
-  version = "44.1.10";
+  version = "44.2.1";
 
   src = fetchFromGitHub {
     owner = "jdalrymple";
     repo = "gitbeaker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V4jXhJlkyAHNqWWZHU/SuTRTuQyil52u/QTF7Pz9CGQ=";
+    hash = "sha256-ZQNVWoj0frwrsx7t8vWuQQQLm8B4GBTa9Dsl4ABgEwY=";
   };
 
   pnpmDeps = fetchPnpmDeps {
