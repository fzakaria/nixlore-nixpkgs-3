From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/servers/sql/dolt/default.nix
Date: Sun, 15 Dec 2019 13:22:09 +0000
Message-ID: <75693.patch.e5c42c5b7f07@nixpkgs.nixlore.dev>
In-Reply-To: <75693@nixpkgs.nixlore.dev>
References: <75693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75693/commits/e5c42c5b7f07a472aa752d360f30bd10e267be1a
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: robert seaton <robbpseaton@gmail.com>
---
 pkgs/servers/sql/dolt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/dolt/default.nix b/pkgs/servers/sql/dolt/default.nix
index 7fb920aa8fda..a3eda8450fbb 100644
--- a/pkgs/servers/sql/dolt/default.nix
+++ b/pkgs/servers/sql/dolt/default.nix
@@ -17,9 +17,9 @@ buildGoModule rec {
 
     meta = with lib; {
         description = "Relational database with version control and CLI a-la Git.";
-        homepage = https://github.com/liquidata-inc/dolt;
+        homepage = "https://github.com/liquidata-inc/dolt";
         license = licenses.asl20;
         maintainers = with maintainers; [ danbst ];
         platforms = platforms.linux ++ platforms.darwin;
     };
-}
\ No newline at end of file
+}
