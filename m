From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs docs: remove spurious ">"
Date: Thu, 25 Oct 2018 22:47:44 +0000
Message-ID: <49126.patch.bea0b3021c93@nixpkgs.nixlore.dev>
In-Reply-To: <49126@nixpkgs.nixlore.dev>
References: <49126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49126/commits/bea0b3021c9337c4f4b518441db30167eef00074
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index c3b155ab0e9f..69604fcf99da 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2100,7 +2100,7 @@ someVar=$(stripHash $name)
 
   <para>
    In order to alleviate this burden, the <firstterm>setup
-   hook></firstterm>mechanism was written, where any package can include a
+   hook</firstterm>mechanism was written, where any package can include a
    shell script that [by convention rather than enforcement by Nix], any
    downstream reverse-dependency will source as part of its build process. That
    allows the downstream dependency to merely specify its dependencies, and
