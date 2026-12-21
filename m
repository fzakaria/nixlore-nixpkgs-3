From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] qui: drop the main.PolarOrgID ldflag
Date: Mon, 21 Dec 2026 23:17:39 +0000
Message-ID: <605759.patch.1db316697494@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/1db3166974947b359afc441df162e6df9df0f336
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231739.WBQfeYWqmQvQ6bprMT915LgtOdxfWpv1yW2NhUX_YbU@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 2ccafab6211f..18851f59421b 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -69,7 +69,6 @@ buildGo127Module (finalAttrs: {
 
   ldflags = [
     "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
-    "-X main.PolarOrgID="
   ];
 
   checkFlags =
