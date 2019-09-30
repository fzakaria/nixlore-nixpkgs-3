From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zeek: add tobim as maintainer
Date: Mon, 30 Sep 2019 02:36:27 +0000
Message-ID: <70046.patch.7ed57e7c700d@nixpkgs.nixlore.dev>
In-Reply-To: <70046@nixpkgs.nixlore.dev>
References: <70046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70046/commits/7ed57e7c700d6fbed261a9b612decd00bad3fe01
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ids/zeek/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index 22bfa4d9bc97..b087a6c3ae32 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Powerful network analysis framework much different from a typical IDS";
     homepage = "https://www.zeek.org";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ pSub marsam ];
+    maintainers = with maintainers; [ pSub marsam tobim ];
     platforms = platforms.unix;
   };
 }
