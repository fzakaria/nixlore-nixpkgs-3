From: "Bernerd Schaefer" <bj.schaefer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishshell builds on unix platforms
Date: Tue, 16 Sep 2014 07:12:06 +0000
Message-ID: <4113.patch.bba65ab7a593@nixpkgs.nixlore.dev>
In-Reply-To: <4113@nixpkgs.nixlore.dev>
References: <4113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4113/commits/bba65ab7a59310c90ae92938edf2951595d6c8a0
X-GitHub-Login: bernerdschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index adfe44b3bac1..03ecc290d14c 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     description = "Smart and user-friendly command line shell";
     homepage = "http://fishshell.com/";
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ ocharles ];
   };
 }
