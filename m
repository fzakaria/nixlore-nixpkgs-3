From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assaultcube: fix version schema
Date: Mon, 03 Dec 2018 01:30:39 +0000
Message-ID: <51423.patch.7b5bcedddadd@nixpkgs.nixlore.dev>
In-Reply-To: <51423@nixpkgs.nixlore.dev>
References: <51423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51423/commits/7b5bcedddadd559a41c0cfba0f46e9c9ec85b8e2
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/assaultcube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
index 6f742bb64f79..d925d332a99d 100644
--- a/pkgs/games/assaultcube/default.nix
+++ b/pkgs/games/assaultcube/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   # master branch has legacy (1.2.0.2) protocol 1201 and gcc 6 fix.
   pname = "assaultcube";
-  version = "01052017";
+  version = "unstable-2017-05-01";
   name = "${pname}-${version}";
 
   meta = {
