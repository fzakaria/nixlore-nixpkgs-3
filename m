From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Adding the license for xjump
Date: Wed, 07 Feb 2018 17:55:20 +0000
Message-ID: <34706.patch.41f4bfd5f755@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706/commits/41f4bfd5f755c273b49acf05d35a03ccc2cffbe8
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xjump/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/xjump/default.nix b/pkgs/games/xjump/default.nix
index 520b7ccdfb9b..29c89637c1dd 100644
--- a/pkgs/games/xjump/default.nix
+++ b/pkgs/games/xjump/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "The falling tower game";
+    license = licenses.gpl2;
     maintainers = with maintainers; [ pmeunier ];
   };
 }
