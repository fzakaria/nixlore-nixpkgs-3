From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redisinsight: update meta.homepage
Date: Sun, 27 Dec 2026 05:02:56 +0000
Message-ID: <607922.patch.59153dd50a68@nixpkgs.nixlore.dev>
In-Reply-To: <607922@nixpkgs.nixlore.dev>
References: <607922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607922/commits/59153dd50a68db5f356473ad2df5d8ea135832ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4256be79db598d8198c2b945e5c2b90e91bc09f)
---
 pkgs/by-name/re/redisinsight/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 106dd7f82a5a..fb26d8c38ead 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -174,7 +174,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Developer GUI for Redis";
-    homepage = "https://github.com/redis/RedisInsight";
+    downloadPage = "https://github.com/redis/RedisInsight";
+    homepage = "https://redis.io/insight";
     license = lib.licenses.sspl;
     maintainers = with lib.maintainers; [
       tomasajt
