From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] empty-pdf: add license
Date: Wed, 23 Dec 2026 00:01:54 +0000
Message-ID: <606214.patch.1ce93a59e33a@nixpkgs.nixlore.dev>
In-Reply-To: <606214@nixpkgs.nixlore.dev>
References: <606214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606214/commits/1ce93a59e33a3f3210054747e53c5bdc42631314
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
