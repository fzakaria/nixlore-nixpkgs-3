From: "pmdlang" <thuong@pmdlang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pmd-lang: init at 1.0.28
Date: Wed, 16 Dec 2026 10:08:00 +0000
Message-ID: <603133.patch.c14a7d83fc57@nixpkgs.nixlore.dev>
In-Reply-To: <603133@nixpkgs.nixlore.dev>
References: <603133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603133/commits/c14a7d83fc57e51cadebfc241e88da31c13bf784
X-GitHub-Login: pmdlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100800.uuWcy85aX82JNbOf4BnRyUk8ysVjaKiYnks9dNRn5DQ@z>

---
 pkgs/by-name/pm/pmd-lang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmd-lang/package.nix b/pkgs/by-name/pm/pmd-lang/package.nix
index d596365ba99a..11a91e266b2c 100644
--- a/pkgs/by-name/pm/pmd-lang/package.nix
+++ b/pkgs/by-name/pm/pmd-lang/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
     owner = "PMD-Lang";
     repo = "pmd";
     rev = "v${version}";
-    hash = lib.fakeHash;
+    hash = "sha256-FueOd9mdG408b+l5P2Tu87qvTPXt8UOWxSuKuskSxWQ=";
   };
 
   cargoHash = lib.fakeHash;
