From: "Jason Felice" <jason.m.felice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fop: builds on all platforms
Date: Mon, 11 Nov 2019 21:30:55 +0000
Message-ID: <73252.patch.a1d72370dccf@nixpkgs.nixlore.dev>
In-Reply-To: <73252@nixpkgs.nixlore.dev>
References: <73252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73252/commits/a1d72370dccf0c11286bcb4aec0653227be9a213
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/fop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/fop/default.nix b/pkgs/tools/typesetting/fop/default.nix
index a72ca6980774..c681eaa6ddc6 100644
--- a/pkgs/tools/typesetting/fop/default.nix
+++ b/pkgs/tools/typesetting/fop/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = https://xmlgraphics.apache.org/fop/;
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ bjornfor ndowens ];
   };
 }
