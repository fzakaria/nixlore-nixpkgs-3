From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gopass: space-nit
Date: Wed, 07 Aug 2019 02:31:49 +0000
Message-ID: <66244.patch.d6ce9977939e@nixpkgs.nixlore.dev>
In-Reply-To: <66244@nixpkgs.nixlore.dev>
References: <66244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66244/commits/d6ce9977939ecf7719a01457507a0edc36e37b3a
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 7d7757c57047..41a0d6eb7a5a 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -19,7 +19,7 @@ buildGoPackage rec {
     git
     gnupg
     xclip
-  ] ++ stdenv.lib.optional stdenv.isLinux wl-clipboard );
+  ] ++ stdenv.lib.optional stdenv.isLinux wl-clipboard);
 
   postInstall = ''
     mkdir -p \
