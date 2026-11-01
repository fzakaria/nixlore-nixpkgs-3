From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mautrix-telegram: add logn as maintainer
Date: Sun, 01 Nov 2026 14:10:12 +0000
Message-ID: <581772.patch.3c8f29d94ee5@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/3c8f29d94ee5ed39de16a826e74b2b50099c4713
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-telegram/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index ac2aa3765153..0650a3ba1bd8 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -51,6 +51,7 @@ buildGoModule (finalAttrs: {
       bartoostveen
       nyanloutre
       nickcao
+      logn
     ];
     mainProgram = "mautrix-telegram";
   };
