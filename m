From: "Ihar Hrachyshka" <ihar@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Switch homepage for turses to louipc fork
Date: Mon, 11 Mar 2019 22:35:59 +0000
Message-ID: <57461.patch.c59d2d3419b1@nixpkgs.nixlore.dev>
In-Reply-To: <57461@nixpkgs.nixlore.dev>
References: <57461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57461/commits/c59d2d3419b11e6cd9a404d849451f1be6f2afe8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original repo is gone.
---
 .../networking/instant-messengers/turses/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/turses/default.nix b/pkgs/applications/networking/instant-messengers/turses/default.nix
index cffe74a0e806..321e1bb92316 100644
--- a/pkgs/applications/networking/instant-messengers/turses/default.nix
+++ b/pkgs/applications/networking/instant-messengers/turses/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = https://github.com/alejandrogomez/turses;
+    homepage = https://github.com/louipc/turses;
     description = "A Twitter client for the console";
     license = licenses.gpl3;
     maintainers = with maintainers; [ garbas ];
