From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-1.6: remove the cacert 1.5 patch
Date: Fri, 26 Feb 2016 18:33:00 +0000
Message-ID: <13491.patch.8132a5ae7610@nixpkgs.nixlore.dev>
In-Reply-To: <13491@nixpkgs.nixlore.dev>
References: <13491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13491/commits/8132a5ae76106dc8425a58d8a611e0cc804b3070
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in https://github.com/NixOS/nixpkgs/commit/58dbaf69b7abd7a3483d47bd4eede02d68fcdc78
---
 pkgs/development/compilers/go/1.6.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.6.nix b/pkgs/development/compilers/go/1.6.nix
index cb1d396f50a1..122f0d336f71 100644
--- a/pkgs/development/compilers/go/1.6.nix
+++ b/pkgs/development/compilers/go/1.6.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation rec {
   '';
 
   patches = [
-    ./cacert-1.5.patch
     ./remove-tools-1.5.patch
   ]
   # -ldflags=-s is required to compile on Darwin, see
