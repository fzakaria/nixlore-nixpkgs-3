From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] squashme
Date: Mon, 09 Apr 2018 19:27:23 +0000
Message-ID: <38659.patch.50dee8d6d8e4@nixpkgs.nixlore.dev>
In-Reply-To: <38659@nixpkgs.nixlore.dev>
References: <38659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38659/commits/50dee8d6d8e47759cf0632317778ea8149776e50
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/iaca/2.1.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/iaca/2.1.nix b/pkgs/development/tools/iaca/2.1.nix
index 3962bdcc3fae..793a6990028e 100644
--- a/pkgs/development/tools/iaca/2.1.nix
+++ b/pkgs/development/tools/iaca/2.1.nix
@@ -2,6 +2,7 @@
 assert stdenv.system == "x86_64-linux";
 with stdenv.lib;
 
+# v2.1: last version with NHM/WSM arch support
 stdenv.mkDerivation {
   name = "iaca-2.1";
   src = requireFile {
