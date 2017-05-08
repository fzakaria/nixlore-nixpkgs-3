From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] keybase service: Fix indentation for ExecStart
Date: Mon, 08 May 2017 08:01:27 +0000
Message-ID: <25610.patch.ca18759dbac6@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610/commits/ca18759dbac615c856f90a049a50be4e8e3c3f92
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/keybase.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
index 3e1d982ca6fb..52cdca84c430 100644
--- a/nixos/modules/services/networking/keybase.nix
+++ b/nixos/modules/services/networking/keybase.nix
@@ -36,8 +36,8 @@ in {
       description = "Keybase service";
       serviceConfig = {
         ExecStart = ''
-	  ${cfg.package}/bin/keybase service --auto-forked
-	'';
+          ${cfg.package}/bin/keybase service --auto-forked
+        '';
         Restart = "on-failure";
       };
     };
