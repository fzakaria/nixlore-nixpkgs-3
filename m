From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/tools/analysis/hopper/default.nix
Date: Tue, 12 Mar 2019 00:31:52 +0000
Message-ID: <57474.patch.7fffaf92e0ef@nixpkgs.nixlore.dev>
In-Reply-To: <57474@nixpkgs.nixlore.dev>
References: <57474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57474/commits/7fffaf92e0efe5cd35405345323b552701a671f4
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Luis-Hebendanz <22085373+Luis-Hebendanz@users.noreply.github.com>
---
 pkgs/development/tools/analysis/hopper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index 6b404873789a..e628741ad76f 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, pkgs, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name    = "hopper-${version}";
+  pname    = "hopper";
   version = "4.5.7";
   rev = "v{lib.versions.major version}";
 
