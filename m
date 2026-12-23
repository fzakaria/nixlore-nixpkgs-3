From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! fix maintainers
Date: Wed, 23 Dec 2026 17:28:39 +0000
Message-ID: <606549.patch.c4d5c13a0354@nixpkgs.nixlore.dev>
In-Reply-To: <606549@nixpkgs.nixlore.dev>
References: <606549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606549/commits/c4d5c13a0354154a3af990eca10f9084855cbf1b
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yeswiki/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index 3179f40b2aaf..07201a9efc2f 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://yeswiki.net/";
     donationPage = "https://yeswiki.net/?SoutenirYesWiki";
     license = lib.licenses.agpl3Only;
-    maintainers = [];
+    maintainers = [ ];
   };
 })
