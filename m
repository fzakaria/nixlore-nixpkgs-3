From: "Serge Bazanski" <serge@bazanski.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trellis: remove leftover debug clause
Date: Wed, 01 Aug 2018 23:02:05 +0000
Message-ID: <44328.patch.4129f75093bb@nixpkgs.nixlore.dev>
In-Reply-To: <44328@nixpkgs.nixlore.dev>
References: <44328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44328/commits/4129f75093bb28c650cc9d43f417941d3636f46d
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/trellis/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/trellis/default.nix b/pkgs/development/tools/trellis/default.nix
index 1b0f17b660e6..892552559aa7 100644
--- a/pkgs/development/tools/trellis/default.nix
+++ b/pkgs/development/tools/trellis/default.nix
@@ -12,8 +12,6 @@ stdenv.mkDerivation rec {
   name = "trellis-${version}";
   version = "2018.08.01";
 
-  blah = trellisdb;
-
   buildInputs = [
     (boost.override { python = python3; enablePython = true; })
   ];
