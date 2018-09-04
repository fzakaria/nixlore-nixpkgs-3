From: "Robert Schardt" <robert.schardt@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed ghc from buildinput
Date: Tue, 04 Sep 2018 21:16:21 +0000
Message-ID: <46066.patch.b0012a85f5c7@nixpkgs.nixlore.dev>
In-Reply-To: <46066@nixpkgs.nixlore.dev>
References: <46066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46066/commits/b0012a85f5c7797980197d2fc6ebf564e458f42f
X-GitHub-Login: rschardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/chordbook/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/web-apps/chordbook/default.nix b/pkgs/servers/web-apps/chordbook/default.nix
index 687ec27de8a6..4c21be533be6 100644
--- a/pkgs/servers/web-apps/chordbook/default.nix
+++ b/pkgs/servers/web-apps/chordbook/default.nix
@@ -16,7 +16,6 @@ haskell.lib.buildStackProject {
   buildInputs = [ 
     postgresql100 
     zlib
-    ghc
   ];
 
   meta = with lib; {
