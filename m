From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lightum: fix version
Date: Sun, 27 Dec 2026 23:06:55 +0000
Message-ID: <608263.patch.932cfbb9d76d@nixpkgs.nixlore.dev>
In-Reply-To: <608263@nixpkgs.nixlore.dev>
References: <608263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608263/commits/932cfbb9d76d42394434cd5ba6a7ab014a120c6c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightum/package.nix b/pkgs/by-name/li/lightum/package.nix
index 1238b6c6f20a..baf58bfde4f9 100644
--- a/pkgs/by-name/li/lightum/package.nix
+++ b/pkgs/by-name/li/lightum/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "lightum";
-  version = "unstable-2014-06-07";
+  version = "2.3.1-unstable-2014-06-07";
 
   src = fetchFromGitHub {
     owner = "poliva";
