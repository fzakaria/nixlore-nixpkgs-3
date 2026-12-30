From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemrb: 0.9.6 -> 0.9.6.1
Date: Wed, 30 Dec 2026 00:57:10 +0000
Message-ID: <609228.patch.e33d2056b64e@nixpkgs.nixlore.dev>
In-Reply-To: <609228@nixpkgs.nixlore.dev>
References: <609228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609228/commits/e33d2056b64e21b1fa4cd7a675cb0669da9d76f6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gemrb/gemrb/compare/v0.9.6...v0.9.6.1

Changelog: https://github.com/gemrb/gemrb/releases/tag/v0.9.6.1
---
 pkgs/by-name/ge/gemrb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemrb/package.nix b/pkgs/by-name/ge/gemrb/package.nix
index 2b8c0e9516eb..33a129907521 100644
--- a/pkgs/by-name/ge/gemrb/package.nix
+++ b/pkgs/by-name/ge/gemrb/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gemrb";
-  version = "0.9.6";
+  version = "0.9.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gemrb";
     repo = "gemrb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gjSob1vvVO3yddtfY2F7W729DGP2jB06/Yf6ZyFNiZM=";
+    hash = "sha256-vomS+mEpydL9VGWN2rx9vTCleZ88K83qGXqSEYt4R4E=";
   };
 
   # throws when en_US.UTF-8 is missing
