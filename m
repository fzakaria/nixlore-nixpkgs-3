From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moreItertools package had typo
Date: Tue, 17 Feb 2015 05:44:47 +0000
Message-ID: <6382.patch.7ad16801b07d@nixpkgs.nixlore.dev>
In-Reply-To: <6382@nixpkgs.nixlore.dev>
References: <6382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6382/commits/7ad16801b07de5cf35455dc5839f95583c1a5566
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45075e953b78..d06e9fbaa046 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13112,7 +13112,7 @@ let
 
     src = pkgs.fetchurl {
       url = "https://github.com/erikrose/more-itertools/archive/2.2.tar.gz";
-      ha256 = "4606417182e0a1289e23fb7f964a64ca9fdaafb7c1999034dc4fa0cc5850c478";
+      sha256 = "4606417182e0a1289e23fb7f964a64ca9fdaafb7c1999034dc4fa0cc5850c478";
     };
    
     propagatedBuildInputs = with self; [ nose ];
