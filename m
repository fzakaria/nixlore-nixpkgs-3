From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] idrisPackages: fix errors
Date: Tue, 13 Mar 2018 04:21:29 +0000
Message-ID: <36897.patch.9e05a774d495@nixpkgs.nixlore.dev>
In-Reply-To: <36897@nixpkgs.nixlore.dev>
References: <36897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36897/commits/9e05a774d4958ce1bdf4685ad3b903b92ec23e58
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/wl-pprint.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/idris-modules/wl-pprint.nix b/pkgs/development/idris-modules/wl-pprint.nix
index 9ecf05918057..a48332a0fd99 100644
--- a/pkgs/development/idris-modules/wl-pprint.nix
+++ b/pkgs/development/idris-modules/wl-pprint.nix
@@ -7,7 +7,7 @@
 }:
 build-idris-package {
   name = "wl-pprint";
-  version = "2017-03-13";
+  version = "2016-09-28";
 
   src = fetchFromGitHub {
     owner = "shayan-najd";
