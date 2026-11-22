From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] lean4: add alejo7797 to maintainers
Date: Sun, 22 Nov 2026 17:56:06 +0000
Message-ID: <591796.patch.393f09ad68ec@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/393f09ad68ecf0c0292a6b0a30e8b3cc3a61ac61
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122175606.PjOZIfkaCkdvJvnMSaYyxR44rDt57shfFrLRJzSIYFc@z>

---
 pkgs/by-name/le/lean4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8eeaa1eb0111..b6d379300539 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -116,6 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       jthulhu
       nadja-y
       niklashh
+      alejo7797
     ];
     mainProgram = "lean";
   };
