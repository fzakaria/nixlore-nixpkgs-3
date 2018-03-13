From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] idrisPackages.wl-pprint: 2016-09-28 -> 2017-03-13
Date: Tue, 13 Mar 2018 04:21:37 +0000
Message-ID: <36897.patch.98bb021c26ae@nixpkgs.nixlore.dev>
In-Reply-To: <36897@nixpkgs.nixlore.dev>
References: <36897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36897/commits/98bb021c26ae9b7cbeb0d76e204998ec06f42b0a
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/wl-pprint.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/idris-modules/wl-pprint.nix b/pkgs/development/idris-modules/wl-pprint.nix
index a48332a0fd99..9ecf05918057 100644
--- a/pkgs/development/idris-modules/wl-pprint.nix
+++ b/pkgs/development/idris-modules/wl-pprint.nix
@@ -7,7 +7,7 @@
 }:
 build-idris-package {
   name = "wl-pprint";
-  version = "2016-09-28";
+  version = "2017-03-13";
 
   src = fetchFromGitHub {
     owner = "shayan-najd";
