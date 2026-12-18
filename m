From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/spoolman: fix typo
Date: Fri, 18 Dec 2026 15:33:24 +0000
Message-ID: <604260.patch.32ccdb4f08ac@nixpkgs.nixlore.dev>
In-Reply-To: <604260@nixpkgs.nixlore.dev>
References: <604260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604260/commits/32ccdb4f08ac3340deff066aded960f15956d573
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/spoolman.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/spoolman.nix b/nixos/modules/services/misc/spoolman.nix
index 3e871239c955..4e6bd8b166b2 100644
--- a/nixos/modules/services/misc/spoolman.nix
+++ b/nixos/modules/services/misc/spoolman.nix
@@ -11,7 +11,7 @@ in
 
   options.services.spoolman = {
 
-    enable = lib.mkEnableOption "Spoolman, a filament spool inventory management system.";
+    enable = lib.mkEnableOption "Spoolman, a filament spool inventory management system";
 
     environment = lib.mkOption {
       type = lib.types.attrs;
