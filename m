From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] legacyPkgs -> legacyPackages
Date: Mon, 16 Sep 2019 13:11:16 +0000
Message-ID: <68897.patch.af376fdc2343@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/af376fdc2343dfdc748356f491c0b5315defe522
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index 316181c2cc3b..9f4535d4c51a 100644
--- a/flake.nix
+++ b/flake.nix
@@ -17,9 +17,9 @@
       };
 
       packages = {
-        inherit (pkgs) hello nix fuse nlohmann_json boost;
+        inherit (pkgs) hello nix fuse nlohmann_json boost firefox;
       };
 
-      legacyPkgs = pkgs;
+      legacyPackages = pkgs;
     };
 }
