From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] postgrest: 16.4 -> 16.8
Date: Sun, 11 Jan 2026 05:18:40 +0000
Message-ID: <478929.patch.9536cfed7d17@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/9536cfed7d172a2f72c46b0a2e57e8933ab3c035
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
- https://github.com/PostgREST/postgrest/releases#release-v16.5
- https://github.com/PostgREST/postgrest/releases#release-v16.6
- https://github.com/PostgREST/postgrest/releases#release-v16.7
- https://github.com/PostgREST/postgrest/releases#release-v16.8
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ae203085b098..681a8e1ab6f7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2757,12 +2757,12 @@ with haskellLib;
         ])
         # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
         (overrideSrc rec {
-          version = "16.4";
+          version = "16.8";
           src = pkgs.fetchFromGitHub {
             owner = "PostgREST";
             repo = "postgrest";
             rev = "v${version}";
-            hash = "sha256-5hAVzFbbkgMiEjq/3/vwBjfFW2560RugNgAR6sns9dE=";
+            hash = "sha256-3KOEm95tknnYnZMzCOFJf9wnKtwlsPC9vS1RVxSajaE=";
           };
         })
       ];
