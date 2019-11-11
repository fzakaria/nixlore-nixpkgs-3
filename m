From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] polybar: add filalex77 as a maintainer
Date: Mon, 11 Nov 2019 12:19:39 +0000
Message-ID: <73218.patch.d6baaeb8e1b6@nixpkgs.nixlore.dev>
In-Reply-To: <73218@nixpkgs.nixlore.dev>
References: <73218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73218/commits/d6baaeb8e1b6e3f35fb4aeeededd1cb4e684bdac
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polybar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
index d7023fc29f9d..25d533544fdc 100644
--- a/pkgs/applications/misc/polybar/default.nix
+++ b/pkgs/applications/misc/polybar/default.nix
@@ -46,7 +46,7 @@ in stdenv.mkDerivation rec {
         having a black belt in shell scripting.
       '';
       license = licenses.mit;
-      maintainers = [ maintainers.afldcr ];
+      maintainers = with maintainers; [ afldcr filalex77 ];
       platforms = platforms.unix;
     };
 
