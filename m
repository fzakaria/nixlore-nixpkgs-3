From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265-hg: updated to latest commit, fixed package naming issue
Date: Fri, 26 Dec 2014 12:11:42 +0000
Message-ID: <5476.patch.28a0b500aaba@nixpkgs.nixlore.dev>
In-Reply-To: <5476@nixpkgs.nixlore.dev>
References: <5476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5476/commits/28a0b500aaba8aa8908d5bc538382fc2c2b19123
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/x265/hg.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/x265/hg.nix b/pkgs/development/libraries/x265/hg.nix
index db15e223047e..5793bd343388 100644
--- a/pkgs/development/libraries/x265/hg.nix
+++ b/pkgs/development/libraries/x265/hg.nix
@@ -1,7 +1,7 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // rec {
-  version = "hg-${rev}";
-  rev = "eebb372eec893efc50e66806fcc19b1c1bd89683";
-  sha256 = "03dpbjqcmbmyid45560byabybfzy2bvic0gqa6k6hxci6rvmynpi";
+  version = "hg";
+  rev = "5f9f7194267b76f733e9ffb0f9e8b474dfe89a71";
+  sha256 = "056ng8nsadmjf6s7igbgbxmiapjcxpfy6pbayl764xbhpkv4md88";
 })
\ No newline at end of file
