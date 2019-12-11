From: "Ente" <ducksource@duckpond.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hopper: remove unneeded ,
Date: Wed, 11 Dec 2019 17:45:25 +0000
Message-ID: <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
In-Reply-To: <75522@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522/commits/970e6452ed5f94f55487502dbdf0703e8c628adb
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/hopper/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index 78be246eb878..8bb1c5d04f87 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -8,7 +8,6 @@
 , gmpxx
 , ncurses5
 , gnustep
-,
 }:
 stdenv.mkDerivation rec {
   pname = "hopper";
