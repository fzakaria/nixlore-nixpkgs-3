From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lssecret: fix version
Date: Tue, 22 Dec 2026 19:15:53 +0000
Message-ID: <606073.patch.c408b1cfe957@nixpkgs.nixlore.dev>
In-Reply-To: <606073@nixpkgs.nixlore.dev>
References: <606073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606073/commits/c408b1cfe9572d755b5c19f56350975d80467f04
X-GitHub-Login: Sigmanificient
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
