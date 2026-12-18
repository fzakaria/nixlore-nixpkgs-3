From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/92] meilisearch: add debtquity as maintainer
Date: Fri, 18 Dec 2026 20:42:53 +0000
Message-ID: <604396.patch.44918f20ac8d@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/44918f20ac8d3ec9519e3d4f8f37c4faa196341e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer, I use this frequently and can keep it updated

(cherry picked from commit 1349bafc58b4ffb7f359446a4d1e64047c44f3e5)
---
 pkgs/by-name/me/meilisearch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 06729a46781f..7e01ef0d6980 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -78,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       happysalada
       bbenno
+      debtquity
     ];
     platforms = [
       "aarch64-linux"
