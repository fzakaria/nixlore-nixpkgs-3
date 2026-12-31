From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams-for-linux: 2.35.1 -> 2.38.0
Date: Thu, 31 Dec 2026 09:38:18 +0000
Message-ID: <609758.patch.45be3d0c22ae@nixpkgs.nixlore.dev>
In-Reply-To: <609758@nixpkgs.nixlore.dev>
References: <609758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609758/commits/45be3d0c22aec8cd1779bc06dd7c10ca1c55c03f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teams-for-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 08483f8b458d..03b074b5fdfa 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -19,16 +19,16 @@ let
 in
 buildNpmPackage rec {
   pname = "teams-for-linux";
-  version = "2.35.1";
+  version = "2.38.0";
 
   src = fetchFromGitHub {
     owner = "IsmaelMartinez";
     repo = "teams-for-linux";
     tag = "v${version}";
-    hash = "sha256-7kF6Xpk8/W3HOPBvqozyNca10vmJzC5cc/N027kJU6U=";
+    hash = "sha256-BCydjxx/o70LfBfunytbzKeVjHRbYIdYUAtYxjMJcyk=";
   };
 
-  npmDepsHash = "sha256-eYQ24IBBrPQcKx7TAp7BnH7msBq15Mlk6UGhS6nagyw=";
+  npmDepsHash = "sha256-lrkWBiOOT/wfzgwZuYiDbG5r/zP3nPhqga/OCLwucsI=";
 
   nativeBuildInputs = [
     makeWrapper
