From: "Vincent Weisner" <vincentweisner@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update parse.nix
Date: Thu, 01 Nov 2018 14:04:08 +0000
Message-ID: <49588.patch.0607adde1a5d@nixpkgs.nixlore.dev>
In-Reply-To: <49588@nixpkgs.nixlore.dev>
References: <49588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49588/commits/0607adde1a5d4c933986c6a7a169c44ee9ef3469
X-GitHub-Login: vincrusher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 2bf6d6947701..be73a6d252f0 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -104,7 +104,7 @@ rec {
     wasm32   = { bits = 32; significantByte = littleEndian; family = "wasm"; };
     wasm64   = { bits = 64; significantByte = littleEndian; family = "wasm"; };
     
-    alpha    = { bits = 64; significantBye = littleEndian; family = "alpha"; };
+    alpha    = { bits = 64; significantByte = littleEndian; family = "alpha"; };
 
     avr      = { bits = 8; family = "avr"; };
   };
