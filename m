From: "Ian Grant Jeffries" <ian@housejeffries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-plugins: update neomake
Date: Sat, 05 Mar 2016 06:17:29 +0000
Message-ID: <13685.patch.1659ba54b339@nixpkgs.nixlore.dev>
In-Reply-To: <13685@nixpkgs.nixlore.dev>
References: <13685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13685/commits/1659ba54b33976f8affe4a49d3414f7ff3c3f4c3
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 5e6e73419d2e..3dad7b252ea7 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -369,8 +369,8 @@ rec {
     name = "neomake-2016-02-20";
     src = fetchgit {
       url = "git://github.com/benekastah/neomake";
-      rev = "645c433b73f527badaac5e315f1ea16e7d34ef99";
-      sha256 = "0vprly61xhl7pqqp8nfr8vanl6ddq7kf5asqz4kpfdpgnbdxrdlc";
+      rev = "e3f6fc538cecf478f826df58314a94b2da936b9f";
+      sha256 = "0wzh7gf9iqa7vdh2j1h1lwjl05xz4r2ci9zz5b78bkwn02pigh29";
     };
     dependencies = [];
 
