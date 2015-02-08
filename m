From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] vimPlugins.YouCompleteMe: updated to latest
Date: Sun, 08 Feb 2015 19:22:57 +0000
Message-ID: <6237.patch.e4c0ee53d28c@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/e4c0ee53d28c9b087e140e6e5829af660253f227
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 548519e7abb9..3bd90143f1bf 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -530,8 +530,8 @@ rec {
   YouCompleteMe = addRtp "${rtpPath}/youcompleteme" (stdenv.mkDerivation {
     src = fetchgit {
       url = "https://github.com/Valloric/YouCompleteMe.git";
-      rev = "87b42c689391b69968950ae99c3aaacf2e14c329";
-      sha256 = "1f3pywv8bsqyyakvyarg7z9m73gmvp1lfbfp2f2jj73jmmlzb2kv";
+      rev = "035b6ca862da3bba0ab8aad388a485758311a464";
+      sha256 = "9cd8fc8bb9b35e7a164d62fa8e3a1bd3be7e18f4d46c78b5827612f32b9541d5";
      };
 
     name = "vimplugin-youcompleteme-2014-10-06";
