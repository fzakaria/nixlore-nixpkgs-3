From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] go_1_13: add kalbasit to maintainers
Date: Thu, 28 Nov 2019 14:17:04 +0000
Message-ID: <74498.patch.aae81a44f2b2@nixpkgs.nixlore.dev>
In-Reply-To: <74498@nixpkgs.nixlore.dev>
References: <74498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74498/commits/aae81a44f2b21fed73f4fb8e15e553b80a268d31
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f93ea5abe1d23f6f12661333f510201fb48b533e)
---
 pkgs/development/compilers/go/1.13.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
index 2ff10d528d8b..d0aeac135225 100644
--- a/pkgs/development/compilers/go/1.13.nix
+++ b/pkgs/development/compilers/go/1.13.nix
@@ -233,7 +233,7 @@ stdenv.mkDerivation rec {
     homepage = http://golang.org/;
     description = "The Go Programming language";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ cstrahan orivej velovix mic92 rvolosatovs ];
+    maintainers = with maintainers; [ cstrahan orivej velovix mic92 rvolosatovs kalbasit ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
