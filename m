From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr: 4.11.0 -> 4.11.1
Date: Tue, 22 Dec 2026 06:01:39 +0000
Message-ID: <605865.patch.58eb8b60acd0@nixpkgs.nixlore.dev>
In-Reply-To: <605865@nixpkgs.nixlore.dev>
References: <605865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605865/commits/58eb8b60acd0f103e8f60a64df4ab050b334c081
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index f8e8c077db6a..a9eb3d7606bb 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -10,11 +10,11 @@
 appimageTools.wrapType2 (finalAttrs: {
 
   pname = "zettlr";
-  version = "4.11.0";
+  version = "4.11.1";
 
   src = fetchurl {
     url = "https://github.com/Zettlr/Zettlr/releases/download/v${finalAttrs.version}/Zettlr-${finalAttrs.version}-x86_64.appimage";
-    hash = "sha256-6bVAbWLiyeX+862wkod2adhJ0Wohc3XE4XNs+ceqm9c=";
+    hash = "sha256-ImqUn0RRcyxlvcUnqr7QK7W6fFIt2SHBGRAteG3XxMY=";
   };
 
   extraPkgs = pkgs: [
