From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: add debtquity as maintainer
Date: Fri, 18 Dec 2026 00:42:57 +0000
Message-ID: <604014.patch.5bf62bd5e6c9@nixpkgs.nixlore.dev>
In-Reply-To: <604014@nixpkgs.nixlore.dev>
References: <604014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604014/commits/5bf62bd5e6c9c940e866479bc9efb48aaa697938
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer, I use this frequently and can keep it updated

(cherry picked from commit 1349bafc58b4ffb7f359446a4d1e64047c44f3e5)
---
 pkgs/by-name/me/meilisearch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 75b01b1a675f..0033d19ea710 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -45,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       happysalada
       bbenno
+      debtquity
     ];
     platforms = [
       "aarch64-linux"
