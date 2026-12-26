From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] lssecret: fix version
Date: Sat, 26 Dec 2026 20:31:49 +0000
Message-ID: <607759.patch.c408b1cfe957@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/c408b1cfe9572d755b5c19f56350975d80467f04
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lssecret/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lssecret/package.nix b/pkgs/by-name/ls/lssecret/package.nix
index 4424dc60a2d6..b009b5c243bc 100644
--- a/pkgs/by-name/ls/lssecret/package.nix
+++ b/pkgs/by-name/ls/lssecret/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "lssecret";
-  version = "unstable-2022-12-02";
+  version = "0-unstable-2022-12-02";
 
   src = fetchFromGitLab {
     owner = "GrantMoyer";
