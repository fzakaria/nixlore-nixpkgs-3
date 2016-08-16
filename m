From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] configuration-hackage2nix.yaml: enable builds of language-puppet
Date: Tue, 16 Aug 2016 12:48:23 +0000
Message-ID: <17778.patch.6e96627f60ff@nixpkgs.nixlore.dev>
In-Reply-To: <17778@nixpkgs.nixlore.dev>
References: <17778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17778/commits/6e96627f60ff6e949b0eea6c836bbe59d3c7d20f
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/14929.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 860ed1fec0cf..003fef4f096b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2825,7 +2825,6 @@ dont-distribute-packages:
   language-lua-qq:                              [ i686-linux, x86_64-darwin, x86_64-linux ]
   language-mixal:                               [ i686-linux, x86_64-linux ]
   language-objc:                                [ i686-linux, x86_64-linux ]
-  language-puppet:                              [ i686-linux, x86_64-darwin, x86_64-linux ]
   language-python-colour:                       [ i686-linux, x86_64-darwin, x86_64-linux ]
   language-qux:                                 [ i686-linux, x86_64-darwin, x86_64-linux ]
   language-sh:                                  [ i686-linux, x86_64-linux ]
