From: "snaar" <snaar@snaar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lesspipe: add missing dependency on 'file'
Date: Sun, 22 Jul 2018 21:17:28 +0000
Message-ID: <43985.patch.e0d5f644ac0b@nixpkgs.nixlore.dev>
In-Reply-To: <43985@nixpkgs.nixlore.dev>
References: <43985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43985/commits/e0d5f644ac0b63570f5aa989072e71312cadbb5b
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lesspipe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 46324f912c52..25c5e826648f 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, perl }:
+{ stdenv, fetchFromGitHub, perl, file }:
 
 stdenv.mkDerivation rec {
   name = "lesspipe-${version}";
