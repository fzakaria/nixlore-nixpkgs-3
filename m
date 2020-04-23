From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] cut commented lines
Date: Thu, 23 Apr 2020 00:09:13 +0000
Message-ID: <85827.patch.9eb3b8a5c28d@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827/commits/9eb3b8a5c28d86b16106e1005d8766c0293ce332
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/resholve/deps.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
index a4817f57a0cd..cb75c4c14c87 100644
--- a/pkgs/development/misc/resholve/deps.nix
+++ b/pkgs/development/misc/resholve/deps.nix
@@ -75,9 +75,7 @@ rec {
       files, dozens of which get interpreter script patches in fixup.
       */
       extraPostFetch = ''
-        #find . -maxdepth 1 -type d | sort
         rm -rf Python-2.7.13 benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
-        # find . -maxdepth 1 -type d | sort
       '';
     };
 
