From: =?utf-8?q?Christian_L=C3=BCtke-Stetzkamp?= <christian@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.http-streams: mark not broken
Date: Sat, 08 Feb 2020 19:33:09 +0000
Message-ID: <79556.patch.7a309c18f9ae@nixpkgs.nixlore.dev>
In-Reply-To: <79556@nixpkgs.nixlore.dev>
References: <79556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79556/commits/7a309c18f9aeaf7ba78c7f7f68869fe9d91342e6
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #79227
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 37eec58d9348..be4dc5d90891 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6245,7 +6245,6 @@ broken-packages:
   - http-querystring
   - http-response-decoder
   - http-shed
-  - http-streams
   - http-wget
   - http2-client
   - http2-client-exe
