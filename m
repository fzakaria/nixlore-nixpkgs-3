From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miller: 6.22.0 -> 6.24.0
Date: Mon, 23 Nov 2026 01:19:21 +0000
Message-ID: <591927.patch.c0f3148c30ed@nixpkgs.nixlore.dev>
In-Reply-To: <591927@nixpkgs.nixlore.dev>
References: <591927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591927/commits/c0f3148c30ed2f61c22f8a8107d36516668fe2c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123011921.BJ3xU2a1nmzq2J9-0JNUBg3UUZoBlOq2kmZLJ16VFTQ@z>

---
 pkgs/by-name/mi/miller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miller/package.nix b/pkgs/by-name/mi/miller/package.nix
index a70340a50502..f09fd099be2e 100644
--- a/pkgs/by-name/mi/miller/package.nix
+++ b/pkgs/by-name/mi/miller/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "miller";
-  version = "6.22.0";
+  version = "6.24.0";
 
   src = fetchFromGitHub {
     owner = "johnkerl";
     repo = "miller";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VIdX7yO45jjaYApNCays4knwLIjRG8GNkWeNGXKIs6M=";
+    hash = "sha256-FtqmGsL7L4JH0mebidqEQrxtc9C69o8bkCRhjN1Anzk=";
   };
 
   outputs = [
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "man"
   ];
 
-  vendorHash = "sha256-9ioeIPtEWmC3vY3rIPdRl3+0a2cKpH7VhmLVi7ioQK8=";
+  vendorHash = "sha256-Y4IfqkFBSu/5L/3HKXpZEcuyk8Gb9GM/OqZEU4E2574=";
 
   subPackages = [ "cmd/mlr" ];
 
