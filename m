From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js_3: 3.6.1 -> 3.10.1
Date: Fri, 18 Dec 2026 23:02:35 +0000
Message-ID: <604439.patch.b75eef5d5003@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/b75eef5d500376840d9191057c6db61b952df611
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js_3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiki-js_3/package.nix b/pkgs/by-name/wi/wiki-js_3/package.nix
index b889a529ab2b..1262df35ee2f 100644
--- a/pkgs/by-name/wi/wiki-js_3/package.nix
+++ b/pkgs/by-name/wi/wiki-js_3/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-frontend";
     sourceRoot = "${finalAttrs.src.name}/frontend";
-    npmDepsHash = "sha256-+l8UgBaRgs4p26HXDNClX4t5P1jEBZWLR+ofXVF3LYA=";
+    npmDepsHash = "sha256-itLBF0FPPeF3URo36UHBqPJ0iJ4tRT6T3Ebr7awEvNA=";
 
     dontNpmInstall = true;
 
