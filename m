From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mautrix-telegram: add logn as maintainer
Date: Sun, 01 Nov 2026 14:10:14 +0000
Message-ID: <581772.patch.b08d388fff31@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/b08d388fff3145992d6dcfb00f795304fa716ce7
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-telegram/package.nix       | 1 +
 pkgs/by-name/ma/mautrix-telegram_26_09/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index e9773cff4f84..7820439849bb 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -50,6 +50,7 @@ buildGoModule (finalAttrs: {
       bartoostveen
       nyanloutre
       nickcao
+      logn
     ];
     mainProgram = "mautrix-telegram";
   };
diff --git a/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix b/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix
index 61bf1a472762..07136eb11b43 100644
--- a/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram_26_09/package.nix
@@ -49,6 +49,7 @@ buildGoModule (finalAttrs: {
       bartoostveen
       nyanloutre
       nickcao
+      logn
     ];
     mainProgram = "mautrix-telegram";
   };
