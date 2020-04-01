From: "Robert Djubek" <envy1988@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] glirc: fix build
Date: Wed, 01 Apr 2020 11:37:19 +0000
Message-ID: <83963.patch.fbb1a3f080a7@nixpkgs.nixlore.dev>
In-Reply-To: <83963@nixpkgs.nixlore.dev>
References: <83963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83963/commits/fbb1a3f080a748819930f2ca9e720cf174179701
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same for `hookup` which is part of/required by irc-core/glirc
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 2d6d30a44caf..1cef47e0faa7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2458,7 +2458,7 @@ package-maintainers:
     # - pipes-mongodb
     - streaming-wai
   kiwi:
-    # - glirc
+    - glirc
     - matterhorn
     - mattermost-api
     - mattermost-api-qc
