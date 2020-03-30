From: "bhougland18" <benjamin.hougland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/tools/misc/babashka/default.nix
Date: Mon, 30 Mar 2020 13:33:30 +0000
Message-ID: <83776.patch.0f5d470e111d@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776/commits/0f5d470e111dae33a9be2f5206d9e360fe3f6037
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/tools/misc/babashka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
index b6aae0d2813a..c78313bd7fe8 100644
--- a/pkgs/tools/misc/babashka/default.nix
+++ b/pkgs/tools/misc/babashka/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec{
     cp bb $out/bin/bb
   '';
 
-  meta = with lib; {
+  meta = {
     description = "A Clojure babushka for the grey areas of Bash";
     homepage = https://github.com/borkdude/babashka;
     license = licenses.epl10;
