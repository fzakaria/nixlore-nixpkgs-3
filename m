From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: add debtquity as maintainer
Date: Thu, 17 Dec 2026 21:07:22 +0000
Message-ID: <603927.patch.1349bafc58b4@nixpkgs.nixlore.dev>
In-Reply-To: <603927@nixpkgs.nixlore.dev>
References: <603927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603927/commits/1349bafc58b4ffb7f359446a4d1e64047c44f3e5
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer, I use this frequently and can keep it updated
---
 pkgs/by-name/me/meilisearch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index a3cb57161765..f7153ee81de1 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -85,6 +85,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       happysalada
       bbenno
+      debtquity
     ];
     platforms = [
       "aarch64-linux"
