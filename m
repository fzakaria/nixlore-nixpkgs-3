From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsky-cli: 0.0.82 -> 0.0.83
Date: Wed, 23 Dec 2026 09:15:28 +0000
Message-ID: <606326.patch.144cd0b639ee@nixpkgs.nixlore.dev>
In-Reply-To: <606326@nixpkgs.nixlore.dev>
References: <606326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606326/commits/144cd0b639ee6cd20a2bfa70c7750d5021843657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsky-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bs/bsky-cli/package.nix b/pkgs/by-name/bs/bsky-cli/package.nix
index 6674d6f33675..58b11c289855 100644
--- a/pkgs/by-name/bs/bsky-cli/package.nix
+++ b/pkgs/by-name/bs/bsky-cli/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bsky-cli";
-  version = "0.0.82";
+  version = "0.0.83";
 
   src = fetchFromGitHub {
     owner = "mattn";
     repo = "bsky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Qtr9Q01ZbjfrZFw8315hDGiX2CmyQ0ru1MhqTvdjVw=";
+    hash = "sha256-l+daIttarFjADdPLKEbo2G/7CSlzdNxaTXMvikAbXd8=";
   };
 
-  vendorHash = "sha256-pICYDE5rpGdyII53Ucxx2u51MG604/yjz9W9xsO3ZLs=";
+  vendorHash = "sha256-DMnuS/kXa856K56LS1H90licFoy6pfiZJzEd7jhkoag=";
 
   buildInputs = [
     libpcap
