From: "Pi3r" <pierrer@pi3r.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] configuration-hackage2nix: language-puppet
Date: Tue, 26 Jun 2018 12:42:59 +0000
Message-ID: <42612.patch.21616dea7a37@nixpkgs.nixlore.dev>
In-Reply-To: <42612@nixpkgs.nixlore.dev>
References: <42612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42612/commits/21616dea7a37480facaeaac4ec6a1cfb16412a9f
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable darwin build for language-puppet.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index d87a84c3c778..924703a5bba9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6543,7 +6543,7 @@ dont-distribute-packages:
   language-oberon:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-objc:                                [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-pig:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
-  language-puppet:                              [ i686-linux, x86_64-darwin ]
+  language-puppet:                              [ i686-linux]
   language-python-colour:                       [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-python-test:                         [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-python:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
