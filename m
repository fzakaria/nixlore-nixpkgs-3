From: "Pi3r" <pradermecker@yahoo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] Update configuration-hackage2nix.yaml
Date: Tue, 30 May 2017 14:21:21 +0000
Message-ID: <26240.patch.a36538f33c07@nixpkgs.nixlore.dev>
In-Reply-To: <26240@nixpkgs.nixlore.dev>
References: <26240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26240/commits/a36538f33c071b0236e68ae99719c025dd4e6ab2
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 3c8b7aaa7ce7..e15482a6708c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6374,7 +6374,7 @@ dont-distribute-packages:
   language-oberon:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-objc:                                [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-pig:                                 [ i686-linux, x86_64-linux, x86_64-darwin ]
-  language-puppet:                              [ i686-linux ]
+  language-puppet:                              [ i686-linux, x86_64-darwin ]
   language-python-colour:                       [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-python-test:                         [ i686-linux, x86_64-linux, x86_64-darwin ]
   language-python:                              [ i686-linux, x86_64-linux, x86_64-darwin ]
