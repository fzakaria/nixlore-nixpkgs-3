From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.32.0 -> 4.32.1
Date: Sun, 20 Dec 2026 21:16:07 +0000
Message-ID: <605218.patch.898ff68b0519@nixpkgs.nixlore.dev>
In-Reply-To: <605218@nixpkgs.nixlore.dev>
References: <605218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605218/commits/898ff68b051952a16693120093f8453c5ceaefd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
