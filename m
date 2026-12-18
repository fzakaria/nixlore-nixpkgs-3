From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] xannotate: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:26 +0000
Message-ID: <604439.patch.b6734424e0f6@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/b6734424e0f648ba7fc97e56c348a9c18e3aaeab
X-GitHub-Login: Merded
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
