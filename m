From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arcanist: add fgaz to maintainers
Date: Mon, 21 Dec 2026 15:49:43 +0000
Message-ID: <605591.patch.cdd21e4c144f@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591/commits/cdd21e4c144f094dd043a76afcc3d8ef9ba97b84
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index d4aa8c839756..1e3eee512e12 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command line interface to Phorge and Phabricator";
     homepage = "https://we.phorge.it/";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.unix;
     mainProgram = "arc";
   };
