From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] xannotate: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:20 +0000
Message-ID: <607829.patch.aabbc9485908@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/aabbc9485908409dd4ef3b01f66f6ade491e4663
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xannotate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xannotate/package.nix b/pkgs/by-name/xa/xannotate/package.nix
index ddaecf7ddb4a..e49e2122157c 100644
--- a/pkgs/by-name/xa/xannotate/package.nix
+++ b/pkgs/by-name/xa/xannotate/package.nix
@@ -6,7 +6,7 @@
 }:
 stdenv.mkDerivation {
   pname = "xannotate";
-  version = "20150301-unstable-2022-06-04";
+  version = "0-unstable-2022-06-04";
 
   src = fetchFromGitHub {
     owner = "blais";
