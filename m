From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unnecessary comment
Date: Tue, 10 Mar 2020 21:54:18 +0000
Message-ID: <82282.patch.a816a0a84cc0@nixpkgs.nixlore.dev>
In-Reply-To: <82282@nixpkgs.nixlore.dev>
References: <82282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82282/commits/a816a0a84cc06cd2447cc6a4573e0f51b7ae797f
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Cole Helbling <cole.e.helbling@outlook.com>
---
 pkgs/tools/misc/zoxide/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
index 42436de096dd..33d6a8bbcaca 100644
--- a/pkgs/tools/misc/zoxide/default.nix
+++ b/pkgs/tools/misc/zoxide/default.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage rec {
   };
 
   buildInputs = [
-    # Example Run-time Additional Dependencies
     fzf
   ];
 
