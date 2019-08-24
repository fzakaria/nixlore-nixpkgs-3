From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/blockchains/pivx.nix
Date: Sat, 24 Aug 2019 21:33:57 +0000
Message-ID: <67412.patch.7612677f3501@nixpkgs.nixlore.dev>
In-Reply-To: <67412@nixpkgs.nixlore.dev>
References: <67412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67412/commits/7612677f3501878ca2284501940a0822b917b4ed
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @lassulus for fixing this typo!

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/applications/blockchains/pivx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/pivx.nix b/pkgs/applications/blockchains/pivx.nix
index 5d0c2d8ba977..22fdc7f51c5c 100644
--- a/pkgs/applications/blockchains/pivx.nix
+++ b/pkgs/applications/blockchains/pivx.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation rec {
     # TODO
     # upstream doesn't support newer openssl versions
     # https://github.com/PIVX-Project/PIVX/issues/748
-    # openssl_1_0_2 should be replaced with opennsl ASAP
+    # openssl_1_0_2 should be replaced with openssl ASAP
   };
 }
