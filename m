From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/sway: add padding whitespace
Date: Mon, 11 Mar 2019 15:45:46 +0000
Message-ID: <57405.patch.a454b4de820e@nixpkgs.nixlore.dev>
In-Reply-To: <57405@nixpkgs.nixlore.dev>
References: <57405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57405/commits/a454b4de820e145ff80833d1b678eb9c41607e7e
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is mostly to try to let github let me mark my PR as ready to
review, because there's no button to do that and I think it doesn't
update on force pushes.
---
 nixos/modules/programs/sway.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index a1dd899aead5..f636c5aab84b 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -26,7 +26,7 @@ let
     paths = [ swayWrapped swayPackage ];
   };
 in {
-  options.programs.sway= {
+  options.programs.sway = {
     enable = mkEnableOption ''
       Sway, the i3-compatible tiling Wayland compositor.
     '';
