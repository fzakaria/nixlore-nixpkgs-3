From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] relax platform restriction
Date: Tue, 17 Apr 2018 09:44:35 +0000
Message-ID: <39056.patch.f44c79e27370@nixpkgs.nixlore.dev>
In-Reply-To: <39056@nixpkgs.nixlore.dev>
References: <39056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39056/commits/f44c79e27370fbc59835402035140ad80b79c971
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/jumanpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/jumanpp/default.nix b/pkgs/tools/text/jumanpp/default.nix
index 9d1bfcb35eaa..c4cb12cb6938 100644
--- a/pkgs/tools/text/jumanpp/default.nix
+++ b/pkgs/tools/text/jumanpp/default.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
     homepage = http://nlp.ist.i.kyoto-u.ac.jp/index.php?JUMAN++;
     license = licenses.asl20;
     maintainers = with maintainers; [ mt-caret ];
-    platforms = platforms.x86_64;
+    platforms = platforms.all;
   };
 }
