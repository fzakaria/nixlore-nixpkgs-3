From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndg-httpsclient: fix license
Date: Thu, 22 Oct 2015 10:00:53 +0000
Message-ID: <10531.patch.3ca9ad0b253d@nixpkgs.nixlore.dev>
In-Reply-To: <10531@nixpkgs.nixlore.dev>
References: <10531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10531/commits/3ca9ad0b253da772ed4a482e87b8d03e6a6a2dbe
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix issue #10530
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 200a26f6b64a..30e4184369ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4341,7 +4341,7 @@ let
     meta = {
       homepage = https://github.com/cedadev/ndg_httpsclient/;
       description = "Provide enhanced HTTPS support for httplib and urllib2 using PyOpenSSL";
-      license = licenses.bsd;
+      license = licenses.bsd2;
       maintainers = with maintainers; [ DamienCassou ];
     };
   };
