From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngadmin: fix version
Date: Sat, 19 Dec 2026 01:54:29 +0000
Message-ID: <604474.patch.92360b798d05@nixpkgs.nixlore.dev>
In-Reply-To: <604474@nixpkgs.nixlore.dev>
References: <604474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604474/commits/92360b798d0547ef5d8e4d52adab95f32545b969
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngadmin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngadmin/package.nix b/pkgs/by-name/ng/ngadmin/package.nix
index 1bb3de22ef0a..77396100056a 100644
--- a/pkgs/by-name/ng/ngadmin/package.nix
+++ b/pkgs/by-name/ng/ngadmin/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "ngadmin";
-  version = "unstable-2020-10-05";
+  version = "0-unstable-2016-10-05";
 
   src = fetchFromGitHub {
     owner = "Alkorin";
