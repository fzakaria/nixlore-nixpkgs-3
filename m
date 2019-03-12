From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tamsyn: refactor
Date: Tue, 12 Mar 2019 03:36:12 +0000
Message-ID: <57482.patch.f61b46553398@nixpkgs.nixlore.dev>
In-Reply-To: <57482@nixpkgs.nixlore.dev>
References: <57482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57482/commits/f61b465533981a04ba918ffc4aaae17fd895fddf
X-GitHub-Login: robertseaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: robertseaton <robbpseaton@gmail.com>
---
 pkgs/data/fonts/tamsyn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/tamsyn/default.nix b/pkgs/data/fonts/tamsyn/default.nix
index 49279e7d4b56..91198408d8df 100644
--- a/pkgs/data/fonts/tamsyn/default.nix
+++ b/pkgs/data/fonts/tamsyn/default.nix
@@ -35,7 +35,7 @@ in stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "A monospace bitmap font aimed at programmers";
-    longDescription = '' Tamsyn is a monospace bitmap font, primarily aimed at
+    longDescription = ''Tamsyn is a monospace bitmap font, primarily aimed at
     programmers. It was derived from Gilles Boccon-Gibod's MonteCarlo. Tamsyn
     font was further inspired by Gohufont, Terminus, Dina, Proggy, Fixedsys, and
     Consolas. 
