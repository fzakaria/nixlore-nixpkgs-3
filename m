From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@maschinenpsychologe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unison: use short sha256 sum
Date: Thu, 28 Jul 2016 21:47:01 +0000
Message-ID: <17352.patch.3ef0ca9955e3@nixpkgs.nixlore.dev>
In-Reply-To: <17352@nixpkgs.nixlore.dev>
References: <17352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17352/commits/3ef0ca9955e38d0ad50277c2eedeadbfc6faf152
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@maschinenpsychologe.de>
---
 pkgs/applications/networking/sync/unison/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index 4cd8c998d419..fb122ee2bd78 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation (rec {
   name = "unison-2.48.4";
   src = fetchurl {
     url = "http://www.seas.upenn.edu/~bcpierce/unison/download/releases/stable/${name}.tar.gz";
-    sha256 = "30aa53cd671d673580104f04be3cf81ac1e20a2e8baaf7274498739d59e99de8";
+    sha256 = "1s4xx5crswwq8hkzgalb5q5f5h8sz0ybw12g2203arqxcz6m7aih";
   };
 
   buildInputs = [ ocaml makeWrapper ncurses ];
