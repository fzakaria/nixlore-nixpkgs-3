From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] systemd: Remove shutdown.target.wants
Date: Wed, 19 Mar 2014 09:47:28 +0000
Message-ID: <1985.patch.70fa1bfc92b0@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985/commits/70fa1bfc92b0c921745575974d39e0a50caf93ac
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 3582694a1811..f30e9677b4fe 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -143,7 +143,7 @@ let
       "sockets.target.wants"
       "local-fs.target.wants"
       "multi-user.target.wants"
-      "shutdown.target.wants"
+      #"shutdown.target.wants"
       "timers.target.wants"
     ];
 
