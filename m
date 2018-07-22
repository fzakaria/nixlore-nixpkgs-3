From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lollypop-portal: add version
Date: Sun, 22 Jul 2018 10:32:08 +0000
Message-ID: <43966.patch.d106bf96331b@nixpkgs.nixlore.dev>
In-Reply-To: <43966@nixpkgs.nixlore.dev>
References: <43966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43966/commits/d106bf96331b504a3c29b2198b5c47938474b6ec
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lollypop-portal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/lollypop-portal/default.nix b/pkgs/misc/lollypop-portal/default.nix
index f9cd9ae7df57..914888876d23 100644
--- a/pkgs/misc/lollypop-portal/default.nix
+++ b/pkgs/misc/lollypop-portal/default.nix
@@ -3,7 +3,7 @@
 , kid3, easytag, gobjectIntrospection, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
-  name = "lollypop-portal";
+  name = "lollypop-portal-${version}";
   version = "0.9.7";
 
   src = fetchFromGitLab {
