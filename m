From: "Evils-Devils" <30512529+Evils-Devils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update nixos/modules/services/hardware/fancontrol.nix
Date: Wed, 25 Sep 2019 03:09:23 +0000
Message-ID: <69398.patch.6765f049f2ab@nixpkgs.nixlore.dev>
In-Reply-To: <69398@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398/commits/6765f049f2ab8b2819b263a9a6de9fd1b03d7547
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: markuskowa <markus.kowalewski@gmail.com>
---
 nixos/modules/services/hardware/fancontrol.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index 32ba60721982..616e4add31e8 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -28,7 +28,7 @@ in {
         MINPWM=hwmon0/pwm2=0
         MAXPWM=hwmon0/pwm2=255
       '';
-      description = "Configuration likely generated with pwmconfig.";
+      description = "Contents for configuration file. See <citerefentry><refentrytitle>pwmconfig</refentrytitle><manvolnum>8</manvolnum></citerefentry>.";
     };
   };
 
