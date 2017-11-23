From: "Soham Chowdhury" <chow.soham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stockfish: 7 -> 8
Date: Thu, 23 Nov 2017 04:43:54 +0000
Message-ID: <31958.patch.8775b805030b@nixpkgs.nixlore.dev>
In-Reply-To: <31958@nixpkgs.nixlore.dev>
References: <31958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31958/commits/8775b805030b11f0d68efeaaeb34a52405a755dc
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/stockfish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/stockfish/default.nix b/pkgs/games/stockfish/default.nix
index 14b9b424345d..159f1faf096b 100644
--- a/pkgs/games/stockfish/default.nix
+++ b/pkgs/games/stockfish/default.nix
@@ -7,11 +7,11 @@ in
 
 stdenv.mkDerivation rec {
 
-  name = "stockfish-7";
+  name = "stockfish-8";
 
   src = fetchurl {
     url = "https://stockfish.s3.amazonaws.com/${name}-src.zip";
-    sha256 = "0djzg3h5d9qs27snf0rr6zl6iaki1jb84v8m8k3c2lcjbj2vpwc9";
+    sha256 = "1sachz41kbni88yjxwv5y4vl0gjbnyqvp1kpdm7v56k43zr3dbbv";
   };
 
   buildInputs = [ unzip ];
