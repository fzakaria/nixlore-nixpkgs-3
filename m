From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] changed version = e7aa734
Date: Wed, 29 Oct 2014 03:05:16 +0000
Message-ID: <4714.patch.5d5fa6a4840f@nixpkgs.nixlore.dev>
In-Reply-To: <4714@nixpkgs.nixlore.dev>
References: <4714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4714/commits/5d5fa6a4840ff3292d7d8f7a9de661927548015d
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/hammer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/hammer/default.nix b/pkgs/development/tools/parsing/hammer/default.nix
index 5bc934a98062..7dbbf10b486c 100644
--- a/pkgs/development/tools/parsing/hammer/default.nix
+++ b/pkgs/development/tools/parsing/hammer/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "hammer-${version}";
-  version = "1.0.0-rc3";
+  version = "e7aa734";
 
   src = fetchgit {
     url = "git://github.com/UpstandingHackers/hammer";
