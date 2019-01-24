From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/shells/elvish/default.nix
Date: Thu, 24 Jan 2019 08:52:47 +0000
Message-ID: <54531.patch.dfca0ef4e8d1@nixpkgs.nixlore.dev>
In-Reply-To: <54531@nixpkgs.nixlore.dev>
References: <54531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54531/commits/dfca0ef4e8d19bffa92ca91e55676329829c20c1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `pname` instead of `name`.

Co-Authored-By: AndersonTorres <torres.anderson.85@protonmail.com>
---
 pkgs/shells/elvish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index 9e0be7603d79..80b0f3860514 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -13,7 +13,7 @@ buildGoPackage rec {
 
   src = fetchFromGitHub {
     owner = "elves";
-    repo = "elvish";
+    repo = pname;
     rev = "v${version}";
     sha256 = "1vvbgkpnrnb5aaak4ks45wl0cyp0vbry8bpxl6v2dpmq9x0bscpp";
   };
