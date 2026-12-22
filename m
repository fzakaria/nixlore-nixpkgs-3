From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tinyasr: 0-unstable-2026-11-25 -> 0-unstable-2026-12-10
Date: Tue, 22 Dec 2026 19:44:10 +0000
Message-ID: <606092.patch.3577dfffb13d@nixpkgs.nixlore.dev>
In-Reply-To: <606092@nixpkgs.nixlore.dev>
References: <606092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606092/commits/3577dfffb13d51ef2ddeca57d8fdf6713fef76ea
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyasr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinyasr/package.nix b/pkgs/by-name/ti/tinyasr/package.nix
index bacba537a6b0..5ac9053f2256 100644
--- a/pkgs/by-name/ti/tinyasr/package.nix
+++ b/pkgs/by-name/ti/tinyasr/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tinyasr";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-10";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dkaraush";
     repo = "tinyasr";
-    rev = "e034289132667fa8e87dd8d474a4dc59d447b2dc";
-    hash = "sha256-7dLdnG+XDUqfY5zned139Jk80sMcl0VduXx1MCyRYwc=";
+    rev = "bd8e59900de75a18ce1dc0041d6afb703a53c117";
+    hash = "sha256-LvX03ssQWJW4chY10gZCXBX+9XTiqAW1NRaUNPkc16M=";
   };
 
   # package has no dependencies
