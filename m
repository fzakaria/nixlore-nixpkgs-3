From: "Robin Gloster" <robin@loc-com.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switch to php5.6 as default version
Date: Sun, 15 Mar 2015 00:52:16 +0000
Message-ID: <6814.patch.f912bf6e32cb@nixpkgs.nixlore.dev>
In-Reply-To: <6814@nixpkgs.nixlore.dev>
References: <6814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6814/commits/f912bf6e32cbfe0fd48762b4bc793aafb7441297
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5ed8dc0d2e0..586516f10e91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4604,7 +4604,7 @@ let
 
   perl = if system != "i686-cygwin" then perl520 else sysPerl;
 
-  php = php54;
+  php = php56;
 
   phpPackages = recurseIntoAttrs (import ./php-packages.nix {
     inherit php pkgs;
