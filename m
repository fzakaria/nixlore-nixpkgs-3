From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katriawm: 26.08 -> 26.12
Date: Thu, 12 Nov 2026 05:43:40 +0000
Message-ID: <587037.patch.2d87b1279f44@nixpkgs.nixlore.dev>
In-Reply-To: <587037@nixpkgs.nixlore.dev>
References: <587037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587037/commits/2d87b1279f448d90d55d7cd354bf96ec269c9122
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katriawm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
index 19040253d320..a03ed71b0a08 100644
--- a/pkgs/by-name/ka/katriawm/package.nix
+++ b/pkgs/by-name/ka/katriawm/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "katriawm";
-  version = "26.08";
+  version = "26.12";
 
   src = fetchzip {
     url = "https://www.uninformativ.de/git/katriawm/archives/katriawm-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-q7HwQd/19eV8g2FAJypWWgj7tKphqIL1VusjXtBSnpY=";
+    hash = "sha256-06hOrqiknPLyGYtbxCB1NtE6/OeFobVzgegBjtCFtVM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
