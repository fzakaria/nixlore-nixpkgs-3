From: "Tyler Compton" <xaviosx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] go: add velovix as a maintainer for 1.10
Date: Thu, 22 Feb 2018 04:09:42 +0000
Message-ID: <35311.patch.87900bff4ada@nixpkgs.nixlore.dev>
In-Reply-To: <35311@nixpkgs.nixlore.dev>
References: <35311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35311/commits/87900bff4adab370bdf803743e3fcdb009439deb
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.10.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.10.nix b/pkgs/development/compilers/go/1.10.nix
index 96b2eec51769..c8b3349da96f 100644
--- a/pkgs/development/compilers/go/1.10.nix
+++ b/pkgs/development/compilers/go/1.10.nix
@@ -181,7 +181,7 @@ stdenv.mkDerivation rec {
     homepage = http://golang.org/;
     description = "The Go Programming language";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ cstrahan orivej wkennington ];
+    maintainers = with maintainers; [ cstrahan orivej wkennington velovix ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
