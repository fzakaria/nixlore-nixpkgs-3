From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] vimPlugins.codecompanion-history-nvim: 0-unstable-2026-01-22 -> 2.0.1
Date: Mon, 21 Dec 2026 11:44:06 +0000
Message-ID: <605465.patch.84037ac3d814@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/84037ac3d814a0d41fd43a540ef07edacd06686d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ravitemer/codecompanion-history.nvim/releases/tag/v2.0.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2abab9565bfa..dcdb55fbc7e6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3639,12 +3639,12 @@ final: prev: {
 
   codecompanion-history-nvim = buildVimPlugin {
     pname = "codecompanion-history.nvim";
-    version = "0-unstable-2026-01-22";
+    version = "2.0.1";
     src = fetchFromGitHub {
       owner = "ravitemer";
       repo = "codecompanion-history.nvim";
-      rev = "bc1b4fe06eaaf0aa2399be742e843c22f7f1652a";
-      hash = "sha256-SnzpyXqrAf60Vs7JbwuHmAJ/TNON8wwqNyPN3EGc2Og=";
+      tag = "v2.0.1";
+      hash = "sha256-sSHyy/T05tC5+SiJhELMcqa2msp+4vQXlD5zvewSzK0=";
     };
     meta.homepage = "https://github.com/ravitemer/codecompanion-history.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
