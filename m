From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: 16.4 -> 16.8
Date: Sun, 20 Dec 2026 18:46:03 +0000
Message-ID: <605160.patch.37e5be977d69@nixpkgs.nixlore.dev>
In-Reply-To: <605160@nixpkgs.nixlore.dev>
References: <605160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605160/commits/37e5be977d6963c7fe5727e306527d05f33c530d
X-GitHub-Login: wolfgangwalther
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
