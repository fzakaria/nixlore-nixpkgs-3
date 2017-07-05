From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] NixOS Snapper: fixed typo onCalender
Date: Wed, 05 Jul 2017 14:57:00 +0000
Message-ID: <27154.patch.f635c64626a9@nixpkgs.nixlore.dev>
In-Reply-To: <27154@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154/commits/f635c64626a95c0e07be4ef750b66b617006b7fd
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 03325baa7370..5cc6cf4f16ee 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -131,7 +131,7 @@ in
       description = "Timeline of Snapper Snapshots";
       inherit documentation;
       wantedBy = [ "basic.target" ];
-      timerConfig.OnCalender = cfg.snapshotInterval;
+      timerConfig.OnCalendar = cfg.snapshotInterval;
     };
 
     systemd.services.snapper-cleanup = {
