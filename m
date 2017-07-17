From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hid-listen: fix typo
Date: Mon, 17 Jul 2017 19:32:07 +0000
Message-ID: <27455.patch.75454c3122e2@nixpkgs.nixlore.dev>
In-Reply-To: <27455@nixpkgs.nixlore.dev>
References: <27455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27455/commits/75454c3122e230c4ad21582e6a48468e0fe9c62c
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hid-listen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hid-listen/default.nix b/pkgs/tools/misc/hid-listen/default.nix
index 0695fb915e96..916a6afa66b1 100644
--- a/pkgs/tools/misc/hid-listen/default.nix
+++ b/pkgs/tools/misc/hid-listen/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    mv ./hid_listen $out/bin/$hid_listen
+    mv ./hid_listen $out/bin/hid_listen
   '';
 
   meta = with stdenv.lib; {
