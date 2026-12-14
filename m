From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: 0.30.14 -> 0.30.14-1
Date: Mon, 14 Dec 2026 20:12:53 +0000
Message-ID: <602460.patch.c5364f2a21c4@nixpkgs.nixlore.dev>
In-Reply-To: <602460@nixpkgs.nixlore.dev>
References: <602460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602460/commits/c5364f2a21c4f96d8b334a1a9d30d32aaabd05cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klayout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
index 7346bcbe82f7..4472232a2b36 100644
--- a/pkgs/by-name/kl/klayout/package.nix
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "klayout";
-  version = "0.30.14";
+  version = "0.30.14-1";
 
   src = fetchFromGitHub {
     owner = "KLayout";
     repo = "klayout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PNRVLl93aClju06fROow5mVvQuRddoj4uqbY0fWKv7I=";
+    hash = "sha256-rxr6l6z1L9qqxMeeB2PDzNUBOowM0wqQIqvDbByEx24=";
   };
 
   __structuredAttrs = true;
