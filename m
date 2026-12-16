From: "pmdlang" <thuong@pmdlang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pmd-lang: init at 1.0.28
Date: Wed, 16 Dec 2026 10:07:59 +0000
Message-ID: <603133.patch.b109869423a2@nixpkgs.nixlore.dev>
In-Reply-To: <603133@nixpkgs.nixlore.dev>
References: <603133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603133/commits/b109869423a24aaadc984cd696a8b697a216f6f7
X-GitHub-Login: pmdlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100759.pSHEzqxKLxY6mMwITQgtHuLoOLgmqKcVtIxnKzNTjFE@z>

---
 pkgs/by-name/pm/pmd-lang/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pm/pmd-lang/package.nix b/pkgs/by-name/pm/pmd-lang/package.nix
index 2cc835620234..d596365ba99a 100644
--- a/pkgs/by-name/pm/pmd-lang/package.nix
+++ b/pkgs/by-name/pm/pmd-lang/package.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage rec {
       asl20
     ];
     mainProgram = "pmd";
+    maintainers = with lib.maintainers; [ pmdlang ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
