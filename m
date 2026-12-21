From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.32.0 -> 4.32.1
Date: Mon, 21 Dec 2026 09:41:58 +0000
Message-ID: <605405.patch.e001bc355028@nixpkgs.nixlore.dev>
In-Reply-To: <605405@nixpkgs.nixlore.dev>
References: <605405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605405/commits/e001bc3550289cd734c3da9afa4993a1b7f1b339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 898ff68b051952a16693120093f8453c5ceaefd5)
---
 pkgs/by-name/le/ledger-live-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index a84a4506fad1..e6899e5b49f7 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ledger-live-desktop";
-  version = "4.32.0";
+  version = "4.32.1";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/ledger-live-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-XLbE9eJUbFy8gaC2anmbjXqs3adsg8b274L4fo0gO/w=";
+    hash = "sha256-KLLMnCYdxVEfT51ZesrebMAkZ0h2cd6RxQPXJvP2JyY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
