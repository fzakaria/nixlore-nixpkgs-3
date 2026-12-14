From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puddletag: 2.5.0 -> 3.0.0b1
Date: Mon, 14 Dec 2026 15:05:24 +0000
Message-ID: <602353.patch.7be2c02a5069@nixpkgs.nixlore.dev>
In-Reply-To: <602353@nixpkgs.nixlore.dev>
References: <602353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602353/commits/7be2c02a506927d483de1dfc9572237dce5b35e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puddletag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/puddletag/package.nix b/pkgs/by-name/pu/puddletag/package.nix
index 39435e10899b..616065c2c7b6 100644
--- a/pkgs/by-name/pu/puddletag/package.nix
+++ b/pkgs/by-name/pu/puddletag/package.nix
@@ -11,14 +11,14 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "puddletag";
-  version = "2.5.0";
+  version = "3.0.0b1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "puddletag";
     repo = "puddletag";
     tag = finalAttrs.version;
-    hash = "sha256-Per+olIi2yd2cNRO22Fi6cC7/90AqRP1NpRK1XU1i0A=";
+    hash = "sha256-nXvR4frVvxmQG0tRQwlxDjRsjDoOinlrj0VmY6uzfuo=";
   };
 
   pythonRelaxDeps = true;
