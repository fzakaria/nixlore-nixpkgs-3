From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crex: touchup description as suggested
Date: Tue, 29 Jan 2019 13:03:25 +0000
Message-ID: <54883.patch.c50468a01ec2@nixpkgs.nixlore.dev>
In-Reply-To: <54883@nixpkgs.nixlore.dev>
References: <54883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54883/commits/c50468a01ec25a0d535f3d0fd3ca246e7f44b27b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Co-Authored-By: dtzWill <github@wdtz.org>
---
 pkgs/tools/misc/crex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/crex/default.nix b/pkgs/tools/misc/crex/default.nix
index da644e9622b3..696fbe863832 100644
--- a/pkgs/tools/misc/crex/default.nix
+++ b/pkgs/tools/misc/crex/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   meta = with stdenv.lib; {
-    description = "Explore, test, and check regular expressions in the terminal.";
+    description = "Explore, test, and check regular expressions in the terminal";
     homepage = https://octobanana.com/software/crex;
     license = licenses.mit;
     maintainers = with maintainers; [ dtzWill ];
