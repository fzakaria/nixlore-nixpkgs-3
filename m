From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-combined: readd keymap tests (again)
Date: Sat, 22 Feb 2020 22:13:04 +0000
Message-ID: <80835.patch.59db815c55ba@nixpkgs.nixlore.dev>
In-Reply-To: <80835@nixpkgs.nixlore.dev>
References: <80835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80835/commits/59db815c55bafd23fb0b4b8f255727c46efbcf77
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a539bbf1eebe460f57c700c2240c9da70aabf101)
---
 nixos/release-combined.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index e47e64edb297..a2c78752581c 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -84,6 +84,12 @@ in rec {
       "nixos.tests.installer.simple.x86_64-linux"
       "nixos.tests.installer.swraid.x86_64-linux"
       "nixos.tests.ipv6.x86_64-linux"
+      "nixos.tests.keymap.azerty.x86_64-linux"
+      "nixos.tests.keymap.colemak.x86_64-linux"
+      "nixos.tests.keymap.dvorak.x86_64-linux"
+      "nixos.tests.keymap.dvp.x86_64-linux"
+      "nixos.tests.keymap.neo.x86_64-linux"
+      "nixos.tests.keymap.qwertz.x86_64-linux"
       "nixos.tests.lightdm.x86_64-linux"
       "nixos.tests.login.x86_64-linux"
       "nixos.tests.misc.x86_64-linux"
