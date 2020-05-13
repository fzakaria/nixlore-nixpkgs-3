From: "Sebastien Bariteau" <numkem@numkem.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/tools/the-way/default.nix
Date: Wed, 13 May 2020 01:02:03 +0000
Message-ID: <87710.patch.0bacf5f1f122@nixpkgs.nixlore.dev>
In-Reply-To: <87710@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710/commits/0bacf5f1f1229e28826674e38c410b7bdbd24a13
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lassulus <github@lassul.us>
---
 pkgs/development/tools/the-way/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
index 0a0acee45a00..7c688b0e7f8b 100644
--- a/pkgs/development/tools/the-way/default.nix
+++ b/pkgs/development/tools/the-way/default.nix
@@ -2,7 +2,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "the-way";
-  version = "v0.3.2";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "out-of-cheese-error";
