From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ma1sd: 2.1.1 -> 2.3.0
Date: Sat, 22 Feb 2020 13:10:37 +0000
Message-ID: <80799.patch.b17983e3dd90@nixpkgs.nixlore.dev>
In-Reply-To: <80799@nixpkgs.nixlore.dev>
References: <80799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80799/commits/b17983e3dd9015d26b88ed14deb91b0be52acd09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ma1sd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/ma1sd/default.nix b/pkgs/servers/ma1sd/default.nix
index f35bc3bb3024..541d602e268e 100644
--- a/pkgs/servers/ma1sd/default.nix
+++ b/pkgs/servers/ma1sd/default.nix
@@ -2,7 +2,7 @@
 
 let
   name = "ma1sd-${version}";
-  version = "2.1.1";
+  version = "2.3.0";
   rev = "a112a5e57cb38ad282939d2dcb9c1476e038af39";
 
   src = fetchFromGitHub {
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "a federated matrix identity server; fork of mxisd";
-    homepage = https://github.com/ma1uta/ma1sd;
+    homepage = "https://github.com/ma1uta/ma1sd";
     license = licenses.agpl3;
     maintainers = with maintainers; [ mguentner ];
     platforms = platforms.all;
