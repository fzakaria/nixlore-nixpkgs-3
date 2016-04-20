From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] beam-modules: refactor - remove commented out code
Date: Wed, 20 Apr 2016 21:11:25 +0000
Message-ID: <14858.patch.585c1a8f96bf@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/585c1a8f96bf27fd26cced5015e3e9d3dc434a8a
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 8a79a0b3e40e..1fd899c53c97 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs }: #? import <nixpkgs> {} }:
+{ stdenv, pkgs }:
 
 let
   self = rec {
