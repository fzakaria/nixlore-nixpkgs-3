From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] cubical agda: add homepage to meta
Date: Sun, 05 Jan 2020 19:13:39 +0000
Message-ID: <76994.patch.4f258eda3e01@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/4f258eda3e012f3c13151104bdf6b32fa4d21764
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 949e316fcdf4..459b8f3d4344 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -23,6 +23,7 @@ mkDerivation rec {
   meta = with lib; {
     description =
       "A cubical type theory library for use with the Agda compiler";
+    homepage = src.meta.homepage;
     license = licenses.mit;
     platforms = platforms.unix;
     maintainers = with maintainers; [ alexarice ryanorendorff ];
