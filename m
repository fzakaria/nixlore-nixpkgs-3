From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix indentation
Date: Mon, 16 Feb 2015 19:59:53 +0000
Message-ID: <6373.patch.5e328ef6903c@nixpkgs.nixlore.dev>
In-Reply-To: <6373@nixpkgs.nixlore.dev>
References: <6373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6373/commits/5e328ef6903c6503c76c6d82a9b7de0c7a98671c
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a1d36e6215b..45075e953b78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13111,8 +13111,8 @@ let
     name = "more-itertools-2.2";
 
     src = pkgs.fetchurl {
-       url = "https://github.com/erikrose/more-itertools/archive/2.2.tar.gz";
-       sha256 = "4606417182e0a1289e23fb7f964a64ca9fdaafb7c1999034dc4fa0cc5850c478";
+      url = "https://github.com/erikrose/more-itertools/archive/2.2.tar.gz";
+      ha256 = "4606417182e0a1289e23fb7f964a64ca9fdaafb7c1999034dc4fa0cc5850c478";
     };
    
     propagatedBuildInputs = with self; [ nose ];
