From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_minizinc:_2.11.0_=E2=86=92_2.11.1?=
Date: Tue, 15 Dec 2026 05:17:02 +0000
Message-ID: <602637.patch.7b78ece0b9ef@nixpkgs.nixlore.dev>
In-Reply-To: <602637@nixpkgs.nixlore.dev>
References: <602637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602637/commits/7b78ece0b9ef0a2e7c2777983fbcf6fcedc77c53
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
