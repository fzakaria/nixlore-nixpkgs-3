From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mas: add kinnrai as maintainer
Date: Mon, 12 Oct 2026 18:24:59 +0000
Message-ID: <573304.patch.2421c9124ca7@nixpkgs.nixlore.dev>
In-Reply-To: <573304@nixpkgs.nixlore.dev>
References: <573304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573304/commits/2421c9124ca7066678eab01c69a60eca7b113175
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 2b46f7eec175..9905d36b58fb 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -71,6 +71,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zachcoyle
       tiferrei
+      kinnrai
     ];
     platforms = [
       "aarch64-darwin"
