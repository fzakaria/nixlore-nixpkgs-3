From: "pmdlang" <thuong@pmdlang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pmd-lang: init at 1.0.28
Date: Wed, 16 Dec 2026 10:08:01 +0000
Message-ID: <603133.patch.87f9a3bac148@nixpkgs.nixlore.dev>
In-Reply-To: <603133@nixpkgs.nixlore.dev>
References: <603133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603133/commits/87f9a3bac148f5a0fc50252c60e98776192214a2
X-GitHub-Login: pmdlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100801.Xu9RsTlKqsQCkjDQZA5o2Bwq68m1qRLxeBCrq8DNmyM@z>

---
 pkgs/by-name/pm/pmd-lang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmd-lang/package.nix b/pkgs/by-name/pm/pmd-lang/package.nix
index 11a91e266b2c..f3541a0569cb 100644
--- a/pkgs/by-name/pm/pmd-lang/package.nix
+++ b/pkgs/by-name/pm/pmd-lang/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-FueOd9mdG408b+l5P2Tu87qvTPXt8UOWxSuKuskSxWQ=";
   };
 
-  cargoHash = lib.fakeHash;
+  cargoHash = "sha256-nelFm+AauEQROPQjifdMMd87xQ8qXnDkqXR3e+/De0Y=";
 
   # Statically linked SQLite amalgamation (see build.rs).
   PMD_STATIC_SQLITE = "1";
