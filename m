From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-go: 1.10.0 -> 1.10.1
Date: Mon, 28 Dec 2026 21:37:03 +0000
Message-ID: <608672.patch.b33f0d4c46b8@nixpkgs.nixlore.dev>
In-Reply-To: <608672@nixpkgs.nixlore.dev>
References: <608672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608672/commits/b33f0d4c46b810864752460233aa45fa4ec49e85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-go/package.nix b/pkgs/by-name/wi/wiki-go/package.nix
index e206762172f4..c485d85438f8 100644
--- a/pkgs/by-name/wi/wiki-go/package.nix
+++ b/pkgs/by-name/wi/wiki-go/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "wiki-go";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "leomoon-studios";
     repo = "wiki-go";
     tag = "v${version}";
-    hash = "sha256-rWpameStVNFAvcBOdHLdWnhjMrTML87x7/i61T9Fy9M=";
+    hash = "sha256-tIcmEQ6JxXDmAKvIHpGAUNr55iTWSG9qSAAWRcuTTQc=";
   };
 
   vendorHash = null;
