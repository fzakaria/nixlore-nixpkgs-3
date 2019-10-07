From: "Yann Hodique" <yhodique@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettyping: works on unix platforms
Date: Mon, 07 Oct 2019 04:27:58 +0000
Message-ID: <70568.patch.b30dfb0f99c5@nixpkgs.nixlore.dev>
In-Reply-To: <70568@nixpkgs.nixlore.dev>
References: <70568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70568/commits/b30dfb0f99c56bd32bfebbca82bf60e75f07e853
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/prettyping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/prettyping/default.nix b/pkgs/tools/networking/prettyping/default.nix
index 36700195a1bd..fb0508b3c903 100644
--- a/pkgs/tools/networking/prettyping/default.nix
+++ b/pkgs/tools/networking/prettyping/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/denilsonsa/prettyping;
     description = "A wrapper around the standard ping tool with the objective of making the output prettier, more colorful, more compact, and easier to read";
     license = with licenses; [ mit ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ qoelet ];
   };
 }
