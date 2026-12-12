From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icloudpd: add nadir-ishiguro to maintainers
Date: Sat, 12 Dec 2026 13:55:37 +0000
Message-ID: <601362.patch.d49bbebc4f0d@nixpkgs.nixlore.dev>
In-Reply-To: <601362@nixpkgs.nixlore.dev>
References: <601362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601362/commits/d49bbebc4f0da9938fe176744ce35174cf5f44be
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
