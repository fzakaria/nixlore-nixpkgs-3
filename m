From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] kickstart travis after upstream patch landed
Date: Wed, 29 Oct 2014 03:05:12 +0000
Message-ID: <4714.patch.d625f62e519b@nixpkgs.nixlore.dev>
In-Reply-To: <4714@nixpkgs.nixlore.dev>
References: <4714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4714/commits/d625f62e519b8e99cdc24f299065410a695d2665
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/hammer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/parsing/hammer/default.nix b/pkgs/development/tools/parsing/hammer/default.nix
index 35a737a31998..34807c360cec 100644
--- a/pkgs/development/tools/parsing/hammer/default.nix
+++ b/pkgs/development/tools/parsing/hammer/default.nix
@@ -3,6 +3,7 @@
 stdenv.mkDerivation rec {
 
 name = "hammer-${version}";
+
 version = "1.0.0-rc3";
 
 src = fetchgit {
