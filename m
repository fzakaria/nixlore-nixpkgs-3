From: =?utf-8?q?Micha=C5=82_Krzysztof_Feiler?= <m@mikf.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/window-managers: add cwm to imports
Date: Sun, 29 Sep 2019 21:32:24 +0000
Message-ID: <70035.patch.00633a3e1399@nixpkgs.nixlore.dev>
In-Reply-To: <70035@nixpkgs.nixlore.dev>
References: <70035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70035/commits/00633a3e1399674083e1cf6d96ed52340dd462d0
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per request from @romildo under #70035 https://github.com/NixOS/nixpkgs/pull/70035#pullrequestreview-298166798
---
 nixos/modules/services/x11/window-managers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 2a1f22fa9a4c..c17f3830d0e9 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -11,6 +11,7 @@ in
     ./2bwm.nix
     ./afterstep.nix
     ./bspwm.nix
+    ./cwm.nix
     ./dwm.nix
     ./evilwm.nix
     ./exwm.nix
