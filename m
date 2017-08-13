From: "Casey Rodarmor" <casey@rodarmor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: put tic binary in bin
Date: Sun, 13 Aug 2017 05:17:28 +0000
Message-ID: <28226.patch.555900081dbe@nixpkgs.nixlore.dev>
In-Reply-To: <28226@nixpkgs.nixlore.dev>
References: <28226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28226/commits/555900081dbe9ba821a23b6a6fd88e6d07941246
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index e2c3907e856a..35b6659ad7e3 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation rec {
     moveToOutput "bin/clear" "$out"
     moveToOutput "bin/reset" "$out"
     moveToOutput "bin/tabs" "$out"
+    moveToOutput "bin/tic" "$out"
     moveToOutput "bin/tput" "$out"
     moveToOutput "bin/tset" "$out"
   '';
