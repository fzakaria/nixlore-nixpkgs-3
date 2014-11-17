From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskell-parsek: update to have consistent license
Date: Mon, 17 Nov 2014 08:46:44 +0000
Message-ID: <5012.patch.e6698855a7c8@nixpkgs.nixlore.dev>
In-Reply-To: <5012@nixpkgs.nixlore.dev>
References: <5012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5012/commits/e6698855a7c8eaf38bfc55dd79811e60aaeda746
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/parsek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/parsek/default.nix b/pkgs/development/libraries/haskell/parsek/default.nix
index 6ca9cd719b1f..45bb96561c33 100644
--- a/pkgs/development/libraries/haskell/parsek/default.nix
+++ b/pkgs/development/libraries/haskell/parsek/default.nix
@@ -4,8 +4,8 @@
 
 cabal.mkDerivation (self: {
   pname = "parsek";
-  version = "1.0.1";
-  sha256 = "197hjys71f9qgsw83w3wrmijimjzvb9cy4kywkqr95ack8a7pizn";
+  version = "1.0.1.2";
+  sha256 = "0ybh76cx5y73ywhlv4g2z74x1mvg5n2rxl045mscs6dwcyw9vhbd";
   meta = {
     description = "Parallel Parsing Processes";
     license = self.stdenv.lib.licenses.gpl3;
