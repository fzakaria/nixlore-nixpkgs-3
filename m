From: "samuelskovbakke" <samuel@skovbakke.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch: remove ghastrum as maintainer
Date: Tue, 29 Dec 2026 12:21:28 +0000
Message-ID: <608908.patch.5590d4c47bd6@nixpkgs.nixlore.dev>
In-Reply-To: <608908@nixpkgs.nixlore.dev>
References: <608908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608908/commits/5590d4c47bd6e399eeccee5b926ae267e3232f64
X-GitHub-Login: samuelskovbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetch/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fe/fetch/package.nix b/pkgs/by-name/fe/fetch/package.nix
index ef692c623502..d2e5312a9133 100644
--- a/pkgs/by-name/fe/fetch/package.nix
+++ b/pkgs/by-name/fe/fetch/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/areofyl/fetch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
-      ghastrum
       samuelskovbakke
     ];
     mainProgram = "fetch";
