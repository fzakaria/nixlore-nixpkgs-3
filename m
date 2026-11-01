From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/mautrix: add eymeric as module maintainer
Date: Sun, 01 Nov 2026 14:10:12 +0000
Message-ID: <581772.patch.a513588b60ed@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/a513588b60edbf68a18afe24a1f5df3297c0ebce
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix/discord.nix  | 1 +
 nixos/modules/services/matrix/mautrix/meta.nix     | 2 +-
 nixos/modules/services/matrix/mautrix/signal.nix   | 1 +
 nixos/modules/services/matrix/mautrix/telegram.nix | 1 +
 nixos/modules/services/matrix/mautrix/whatsapp.nix | 1 +
 5 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
index 5d377f9f59be..c4227d7dc1cd 100644
--- a/nixos/modules/services/matrix/mautrix/discord.nix
+++ b/nixos/modules/services/matrix/mautrix/discord.nix
@@ -63,6 +63,7 @@ in
     doc = ./discord.md;
     maintainers = with lib.maintainers; [
       mistyttm
+      eymeric
     ];
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 3a608ff9405f..07761f4f6b34 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -243,5 +243,5 @@ in
     }
   ];
 
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.eymeric ];
 }
diff --git a/nixos/modules/services/matrix/mautrix/signal.nix b/nixos/modules/services/matrix/mautrix/signal.nix
index 3926d25b7360..6c73712c9666 100644
--- a/nixos/modules/services/matrix/mautrix/signal.nix
+++ b/nixos/modules/services/matrix/mautrix/signal.nix
@@ -83,6 +83,7 @@ in
     maintainers = with lib.maintainers; [
       pentane
       frederictobiasc
+      eymeric
     ];
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index ddf1449b9f86..1ce78014d6e6 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -234,6 +234,7 @@ in
     maintainers = with lib.maintainers; [
       euxane
       vskilet
+      eymeric
     ];
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.nix b/nixos/modules/services/matrix/mautrix/whatsapp.nix
index 4b10ccff18e9..b267e62af537 100644
--- a/nixos/modules/services/matrix/mautrix/whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.nix
@@ -87,6 +87,7 @@ in
     maintainers = with lib.maintainers; [
       pentane
       frederictobiasc
+      eymeric
     ];
   };
 }
