From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dwl: make `Dwl` lowercase in description
Date: Thu, 17 Dec 2026 03:10:38 +0000
Message-ID: <603494.patch.842da3e98e99@nixpkgs.nixlore.dev>
In-Reply-To: <603494@nixpkgs.nixlore.dev>
References: <603494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603494/commits/842da3e98e99f1d4983a6febccf71b2dadf6b567
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dwl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index ebee7ad19772..4b80ab57e8d6 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -10,8 +10,8 @@ in
 {
   options.programs.dwl = {
     enable = lib.mkEnableOption ''
-      Dwl is a compact, hackable compositor for Wayland based on wlroots.
-      You can manually launch Dwl by executing "exec dwl" on a TTY.
+      dwl is a compact, hackable compositor for Wayland based on wlroots.
+      You can manually launch dwl by executing "exec dwl" on a TTY.
     '';
 
     package = lib.mkPackageOption pkgs "dwl" {
