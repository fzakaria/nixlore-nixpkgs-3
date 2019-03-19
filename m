From: "Leo Colisson" <leo.colisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawpile: add architecture unix
Date: Tue, 19 Mar 2019 04:01:53 +0000
Message-ID: <57888.patch.da31f7dece77@nixpkgs.nixlore.dev>
In-Reply-To: <57888@nixpkgs.nixlore.dev>
References: <57888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57888/commits/da31f7dece7776bf0e5dcf7c2ff82dc59f579644
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/drawpile/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
index bc8f2c608693..3daf53d647a6 100644
--- a/pkgs/applications/graphics/drawpile/default.nix
+++ b/pkgs/applications/graphics/drawpile/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
     downloadPage = https://drawpile.net/download/;
     license = licenses.gpl3;
     maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.unix;
   };
 }
 
