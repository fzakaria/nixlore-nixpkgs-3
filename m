From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] icloudpd: add nadir-ishiguro to maintainers
Date: Sun, 27 Dec 2026 08:19:42 +0000
Message-ID: <607954.patch.d562d402a9ff@nixpkgs.nixlore.dev>
In-Reply-To: <607954@nixpkgs.nixlore.dev>
References: <607954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607954/commits/d562d402a9ffeff4b01cfc252459e81f64367a8b
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d49bbebc4f0da9938fe176744ce35174cf5f44be)
---
 pkgs/by-name/ic/icloudpd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index 6a8346b594a8..8c76f783eb66 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -71,6 +71,7 @@ python314Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "icloudpd";
     maintainers = with lib.maintainers; [
       anpin
+      nadir-ishiguro
     ];
   };
 })
