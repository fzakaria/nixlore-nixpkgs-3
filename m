From: "Filipe Regadas" <filiperegadas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! Updated list of urls
Date: Mon, 23 Sep 2019 21:43:19 +0000
Message-ID: <69327.patch.4e990b2ff58e@nixpkgs.nixlore.dev>
In-Reply-To: <69327@nixpkgs.nixlore.dev>
References: <69327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69327/commits/4e990b2ff58ee46193183bb9a0a71322bc225a40
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/sbt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
index 01a003fb482a..9c5543cff580 100644
--- a/pkgs/development/tools/build-managers/sbt/default.nix
+++ b/pkgs/development/tools/build-managers/sbt/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
       "https://piccolo.link/sbt-${version}.tgz"
       "https://github.com/sbt/sbt/releases/download/v${version}/sbt-${version}.tgz"
     ];
-    sha256 = "1ncjc4yrnhp2kc5xw3ismnyx5n71541760rzs81hxi8x8vi36x5b";
+    sha256 = "0vrj9wlw5kf6w7nzhf58dyik0n7rnc9aivjpsz85m299j4wyz37d";
   };
 
   patchPhase = ''
