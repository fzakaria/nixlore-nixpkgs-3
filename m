From: =?utf-8?q?Nicol=C3=B2_Balzarotti?= <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unclutter: add missing licence (publicDomain)
Date: Mon, 26 Dec 2016 11:44:37 +0000
Message-ID: <21425.patch.620ebf5449b9@nixpkgs.nixlore.dev>
In-Reply-To: <21425@nixpkgs.nixlore.dev>
References: <21425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21425/commits/620ebf5449b958af34e880099651d0d80a2f2811
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/unclutter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/unclutter/default.nix b/pkgs/tools/misc/unclutter/default.nix
index a8468f8387f2..84546985f72e 100644
--- a/pkgs/tools/misc/unclutter/default.nix
+++ b/pkgs/tools/misc/unclutter/default.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation {
     '';
     maintainers = with maintainers; [ domenkozar ];
     platforms = platforms.unix;
+    license = stdenv.lib.licenses.publicDomain;
   };
 }
