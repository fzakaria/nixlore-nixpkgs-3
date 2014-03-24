From: "vi" <noreply@example.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Include Mnemosyne in nix packages collection.
Date: Mon, 24 Mar 2014 18:56:42 +0000
Message-ID: <2022.patch.ed7c31187645@nixpkgs.nixlore.dev>
In-Reply-To: <2022@nixpkgs.nixlore.dev>
References: <2022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2022/commits/ed7c31187645cf4ac6cb0673fd43a8f0d4798791
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e81a39ec083..7578553f68b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9576,6 +9576,8 @@ let
   mars = callPackage ../games/mars { };
 
   micropolis = callPackage ../games/micropolis { };
+  
+  mnemosyne = callPackage ../games/mnemosyne { };
 
   naev = callPackage ../games/naev { };
 
