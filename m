From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! pythonPackages.npyscreen: init at 4.10.5
Date: Mon, 29 Aug 2016 12:15:41 +0000
Message-ID: <18084.patch.bdae1551618b@nixpkgs.nixlore.dev>
In-Reply-To: <18084@nixpkgs.nixlore.dev>
References: <18084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18084/commits/bdae1551618be4a000da3784ae4ccda699792770
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9859da9b4d8e..b1cfc78be4e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7602,7 +7602,7 @@ in modules // {
       description = "Writing user interfaces without all that ugly mucking about
       in hyperspace";
       homepage = http://www.npcole.com/npyscreen/;
-      license = licenses.bsd;
+      license = licenses.bsd2; # not sure here
     };
   };
 
