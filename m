From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdelta: 3.2.2 -> 3.3.0
Date: Mon, 14 Dec 2026 09:38:57 +0000
Message-ID: <602250.patch.b9726a798375@nixpkgs.nixlore.dev>
In-Reply-To: <602250@nixpkgs.nixlore.dev>
References: <602250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602250/commits/b9726a7983757cc34fbfb803b70ca5fd6cc8645a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdelta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdelta/package.nix b/pkgs/by-name/xd/xdelta/package.nix
index 7ad8fda149e4..ac37342e02a2 100644
--- a/pkgs/by-name/xd/xdelta/package.nix
+++ b/pkgs/by-name/xd/xdelta/package.nix
@@ -12,13 +12,13 @@ assert lzmaSupport -> xz != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdelta";
-  version = "3.2.2";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "jmacd";
     repo = "xdelta";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-flIXs6a9vU/x4ElNhYTEaunAIltRTCeVdgU1dPRNPcQ=";
+    hash = "sha256-0VMkx5u0qq/uP7sCCo++KbtY39Ilv8ZCVh/JZ10ixH0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/xdelta3";
