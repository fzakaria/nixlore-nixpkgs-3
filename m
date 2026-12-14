From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sticky: 1.35 -> 1.36
Date: Mon, 14 Dec 2026 17:52:08 +0000
Message-ID: <602411.patch.5093b4a8c5f0@nixpkgs.nixlore.dev>
In-Reply-To: <602411@nixpkgs.nixlore.dev>
References: <602411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602411/commits/5093b4a8c5f0043c15e3d4f602e98cfbe2131a1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/sticky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/sticky/package.nix b/pkgs/by-name/st/sticky/package.nix
index 4e17c125ffa7..3d92d5a649a2 100644
--- a/pkgs/by-name/st/sticky/package.nix
+++ b/pkgs/by-name/st/sticky/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sticky";
-  version = "1.35";
+  version = "1.36";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "sticky";
     rev = finalAttrs.version;
-    hash = "sha256-hjyjDaE3p52ESwDMwWJS8q6TqvQ7LadsasXTZlDrLgY=";
+    hash = "sha256-felGG7mm+DSXXAIKqL0uuw5Anefe3+bRbAiwnMGBR8M=";
   };
 
   postPatch = ''
