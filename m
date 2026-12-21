From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-plugins: 1.2.37 -> 1.2.38
Date: Mon, 21 Dec 2026 02:01:27 +0000
Message-ID: <605310.patch.14b616e751ac@nixpkgs.nixlore.dev>
In-Reply-To: <605310@nixpkgs.nixlore.dev>
References: <605310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605310/commits/14b616e751ac3e1a5c70c086bba69a6949a2731a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-plugins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
index 880b93e8ee10..1713a00b2da2 100644
--- a/pkgs/by-name/ls/lsp-plugins/package.nix
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -39,7 +39,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lsp-plugins";
-  version = "1.2.37";
+  version = "1.2.38";
 
   outputs = [
     "out"
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/lsp-plugins/lsp-plugins/releases/download/${finalAttrs.version}/lsp-plugins-src-${finalAttrs.version}.tar.gz";
-    hash = "sha256-rn8iskm0GjfbllIpriq3I3Mw+DJ5Np+ZYSd9i/ENLfQ=";
+    hash = "sha256-hfHmeEs/QXVRcj+S6wOg+PPml/mQyMqTv5oEJ7vjsiw=";
   };
 
   # By default, GStreamer plugins are installed right alongside GStreamer itself
