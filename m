From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/mautrix-telegram: remove euxane from maintainers
Date: Sun, 01 Nov 2026 14:10:13 +0000
Message-ID: <581772.patch.51e5f772831a@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/51e5f772831a707529f6f0121b0232228cbc945e
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix/telegram.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index 1ce78014d6e6..efd97f957264 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -232,7 +232,6 @@ in
   meta = {
     doc = ./telegram.md;
     maintainers = with lib.maintainers; [
-      euxane
       vskilet
       eymeric
     ];
