From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] traefik: add adamcstephens as maintainer
Date: Mon, 14 Dec 2026 14:42:05 +0000
Message-ID: <602346.patch.d5e3cddb1c79@nixpkgs.nixlore.dev>
In-Reply-To: <602346@nixpkgs.nixlore.dev>
References: <602346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602346/commits/d5e3cddb1c7996c622c2b9c9c035c828b2148288
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 40d20a8b762a..b7dd6f779201 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -48,6 +48,7 @@ buildGo127Module (finalAttrs: {
     changelog = "https://github.com/traefik/traefik/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      adamcstephens
       djds
       vdemeester
     ];
