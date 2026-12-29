From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rubber: fix broken build
Date: Tue, 29 Dec 2026 19:21:10 +0000
Message-ID: <609071.patch.2f838d62abd4@nixpkgs.nixlore.dev>
In-Reply-To: <609071@nixpkgs.nixlore.dev>
References: <609071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609071/commits/2f838d62abd4eea148acdb6007d57b7a8aaa60ec
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubber/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rubber/package.nix b/pkgs/by-name/ru/rubber/package.nix
index d2c56b3eda7c..6b36d2c4c5db 100644
--- a/pkgs/by-name/ru/rubber/package.nix
+++ b/pkgs/by-name/ru/rubber/package.nix
@@ -11,7 +11,7 @@ let
 
 in
 pypkgs.buildPythonApplication (finalAttrs: {
-  pname = "rubber";
+  pname = "latex-rubber";
   version = "1.6.6";
   pyproject = true;
 
