From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add GitHub user and IRC nick for Eelco
Date: Thu, 16 Nov 2017 12:09:50 +0000
Message-ID: <31739.patch.b6e166379ef4@nixpkgs.nixlore.dev>
In-Reply-To: <31739@nixpkgs.nixlore.dev>
References: <31739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31739/commits/b6e166379ef4e05aa4962c0c9f836c31434680ac
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 83c1fc41fe95..f3b7483bd2f8 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -215,7 +215,7 @@ let maintainers = {
   ederoyd46 = { name = "Matthew Brown"; email = "matt@ederoyd.co.uk"; };
   eduarrrd = { name = "Eduard Bachmakov"; email = "e.bachmakov@gmail.com"; };
   edwtjo = { name = "Edward Tjörnhammar"; email = "ed@cflags.cc"; };
-  eelco = { name = "Eelco Dolstra"; email = "eelco.dolstra@logicblox.com"; };
+  eelco = { name = "Eelco Dolstra"; email = "eelco.dolstra@logicblox.com"; GitHub = "edolstra"; IRC = "niksnut"; };
   ehegnes = { name = "Eric Hegnes"; email = "eric.hegnes@gmail.com"; };
   ehmry = { name = "Emery Hemingway"; email = "emery@vfemail.net"; };
   eikek = { name = "Eike Kettner"; email = "eike.kettner@posteo.de"; };
