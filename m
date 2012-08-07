From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Up version of Dev86 to 0.16.19. 0.16.18 was removed from the server.
Date: Tue, 07 Aug 2012 04:58:45 +0000
Message-ID: <89.patch.f3a6d3448c10@nixpkgs.nixlore.dev>
In-Reply-To: <89@nixpkgs.nixlore.dev>
References: <89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89/commits/f3a6d3448c10a382f6d52b4216d350a6a6210d87
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dev86/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dev86/default.nix b/pkgs/development/compilers/dev86/default.nix
index 0dfb0be96f93..4baf0e64acdd 100644
--- a/pkgs/development/compilers/dev86/default.nix
+++ b/pkgs/development/compilers/dev86/default.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation {
   name = "dev86-0.16.18";
   
   src = fetchurl {
-    url = http://www.debath.co.uk/dev86/Dev86src-0.16.18.tar.gz;
-    sha256 = "1wcg2x8i2fq7kqgazx2il3qfmikyi4kfb23vm45yxlwq72l55604";
+    url = http://www.debath.co.uk/dev86/Dev86src-0.16.19.tar.gz;
+    sha256 = "03nhp0bswyzrqqva1jzdlmnz8jimyzr5kkv282gbdql5ra3qnf9k";
   };
 
   makeFlags = "PREFIX=$(out)";
