From: "FeepingCreature" <default_357-line@yahoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldc: 1.5.0 -> 1.6.0
Date: Sun, 17 Dec 2017 15:08:22 +0000
Message-ID: <32762.patch.5cfca1504e90@nixpkgs.nixlore.dev>
In-Reply-To: <32762@nixpkgs.nixlore.dev>
References: <32762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32762/commits/5cfca1504e9068d8d1bc64920aa5fa6feccb423a
X-GitHub-Login: FeepingCreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index 73d798bb66fd..c55f10e93230 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -2,8 +2,8 @@
 , python, libconfig, lit, gdb, unzip, darwin, bash
 , callPackage
 , bootstrapVersion ? false
-, version ? "1.5.0"
-, ldcSha256 ? "1150sgns03vplni2wd4afk3rgw3rap8rsiipspw0rzxgki5rlr83"
+, version ? "1.6.0"
+, ldcSha256 ? "bec1821b170e4b3f0b071f3fea357172ad90c7a45d64f7542f7843ac4de6a763"
 }:
 
 let
