From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] traefik: add adamcstephens as maintainer
Date: Thu, 17 Dec 2026 21:48:01 +0000
Message-ID: <603954.patch.1437fe7eb596@nixpkgs.nixlore.dev>
In-Reply-To: <603954@nixpkgs.nixlore.dev>
References: <603954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603954/commits/1437fe7eb596ca21af84df736031814121f028c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5e3cddb1c7996c622c2b9c9c035c828b2148288)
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
