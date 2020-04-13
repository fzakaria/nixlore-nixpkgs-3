From: "Christine Dodrill" <me@christine.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/zig/default.nix
Date: Mon, 13 Apr 2020 22:41:58 +0000
Message-ID: <85183.patch.f94bd953685a@nixpkgs.nixlore.dev>
In-Reply-To: <85183@nixpkgs.nixlore.dev>
References: <85183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85183/commits/f94bd953685a4a4e9cbf87306dd171b3a5ed01bf
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Andrew Kelley <andrew@ziglang.org>
---
 pkgs/development/compilers/zig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index cfcb8be2d1a5..d88314e21804 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -41,7 +41,7 @@ llvmPackages.stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description =
-      "Programming languaged designed for robustness, optimality, and clarity";
+      "General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
     homepage = "https://ziglang.org/";
     license = licenses.mit;
     platforms = platforms.unix;
