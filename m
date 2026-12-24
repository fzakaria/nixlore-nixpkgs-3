From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] empty-pdf: add license
Date: Thu, 24 Dec 2026 09:41:55 +0000
Message-ID: <606832.patch.e88cf6cca332@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e88cf6cca332431430a241bc4cbc5d47a6bb5b57
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094155.IWUnxse_mZSd2zYpChj8pAUBFQAVZLdJ435RwEVcDQU@z>

(cherry picked from commit 1ce93a59e33a3f3210054747e53c5bdc42631314)
---
 pkgs/by-name/em/empty-pdf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/em/empty-pdf/package.nix b/pkgs/by-name/em/empty-pdf/package.nix
index 55b13e079355..43fec12be3fa 100644
--- a/pkgs/by-name/em/empty-pdf/package.nix
+++ b/pkgs/by-name/em/empty-pdf/package.nix
@@ -37,5 +37,6 @@ stdenvNoCC.mkDerivation {
       thefossguy
     ];
     platforms = imagemagick.meta.platforms;
+    license = lib.licenses.mit;
   };
 }
