From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invoice2data: 1.0.1 -> 1.4.0
Date: Fri, 11 Dec 2026 09:19:16 +0000
Message-ID: <600697.patch.0473b0bff25c@nixpkgs.nixlore.dev>
In-Reply-To: <600697@nixpkgs.nixlore.dev>
References: <600697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600697/commits/0473b0bff25c359d91acf88eaa0656df067a51fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoice2data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/invoice2data/package.nix b/pkgs/by-name/in/invoice2data/package.nix
index 8bea63632449..b29264106d68 100644
--- a/pkgs/by-name/in/invoice2data/package.nix
+++ b/pkgs/by-name/in/invoice2data/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "invoice2data";
-  version = "1.0.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "invoice-x";
     repo = "invoice2data";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tbPl23r8j+LdlzOvP37D9SBAdeFVTx1+rAflSo+XqRM=";
+    hash = "sha256-eKacEdY7UY98RtwakvR4oTEkv0XNDFQqjyVSBXnHBTM=";
   };
 
   build-system = with python3.pkgs; [
