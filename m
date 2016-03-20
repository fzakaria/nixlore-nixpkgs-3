From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anthy: add maintainer
Date: Sun, 20 Mar 2016 06:14:09 +0000
Message-ID: <14071.patch.9c029c3b05b8@nixpkgs.nixlore.dev>
In-Reply-To: <14071@nixpkgs.nixlore.dev>
References: <14071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14071/commits/9c029c3b05b80f1154919ecc4f48a36a0ffeacbe
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/anthy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/inputmethods/anthy/default.nix b/pkgs/tools/inputmethods/anthy/default.nix
index a421ca16e8ca..4fbd0965c785 100644
--- a/pkgs/tools/inputmethods/anthy/default.nix
+++ b/pkgs/tools/inputmethods/anthy/default.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation {
     description = "Hiragana text to Kana Kanji mixed text Japanese input method";
     homepace    = http://sourceforge.jp/projects/anthy/;
     license     = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ericsagnes ];
     platforms   = platforms.linux;
   };
 
