From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixed up the license
Date: Mon, 20 Aug 2018 13:13:00 +0000
Message-ID: <45380.patch.45aa26d92299@nixpkgs.nixlore.dev>
In-Reply-To: <45380@nixpkgs.nixlore.dev>
References: <45380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45380/commits/45aa26d92299d0701e0ba2e821af54e0dacab311
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index cd62d92d7280..fc778ae3b84f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11382,7 +11382,7 @@ let
     '';
     meta = {
       description = "Secure File Transfer Protocol client";
-      license = stdenv.lib.licenses.unknown;
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
