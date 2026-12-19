From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_minizinc:_2.11.0_=E2=86=92_2.11.1?=
Date: Sat, 19 Dec 2026 04:22:42 +0000
Message-ID: <604513.patch.817e1d086e83@nixpkgs.nixlore.dev>
In-Reply-To: <604513@nixpkgs.nixlore.dev>
References: <604513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604513/commits/817e1d086e835341659ff73f9c1fe7ae713e5332
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b78ece0b9ef0a2e7c2777983fbcf6fcedc77c53)
---
 pkgs/by-name/mi/minizinc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minizinc/package.nix b/pkgs/by-name/mi/minizinc/package.nix
index 6b9b06327557..68c8cf185701 100644
--- a/pkgs/by-name/mi/minizinc/package.nix
+++ b/pkgs/by-name/mi/minizinc/package.nix
@@ -37,13 +37,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "libminizinc";
     tag = finalAttrs.version;
-    hash = "sha256-uCm/LVxBGIguURt67uomH4LBr6mcttDMqZABLvpZH+U=";
+    hash = "sha256-tjHEuIjVKzmuaESdT1C6ie28lykRyRL+aR7CYDwqPRc=";
   };
 
   preConfigure = ''
