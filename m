From: "Sergey Makarov" <setser200018@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: add service generation for swaylock
Date: Wed, 27 May 2020 12:41:44 +0000
Message-ID: <89019.patch.4d806f321ba7@nixpkgs.nixlore.dev>
In-Reply-To: <89019@nixpkgs.nixlore.dev>
References: <89019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89019/commits/4d806f321ba70de00f8a1a8c59cd0d65bdd0f7ba
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index e1a94b0121ac..4c8ea6f452bf 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -777,6 +777,7 @@ in
         # Most of these should be moved to specific modules.
         i3lock = {};
         i3lock-color = {};
+        swaylock = {};
         vlock = {};
         xlock = {};
         xscreensaver = {};
