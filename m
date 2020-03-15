From: "Dave Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/iio: adjust formatting of option description.
Date: Sun, 15 Mar 2020 03:03:57 +0000
Message-ID: <82629.patch.ac20f0fc596a@nixpkgs.nixlore.dev>
In-Reply-To: <82629@nixpkgs.nixlore.dev>
References: <82629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82629/commits/ac20f0fc596a4f4f74ff23e6050c5def7bd6dcc5
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Alyssa Ross <hi@alyssa.is>
---
 nixos/modules/hardware/sensor/iio.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/sensor/iio.nix b/nixos/modules/hardware/sensor/iio.nix
index 86fc196a18a5..4c359c3b1725 100644
--- a/nixos/modules/hardware/sensor/iio.nix
+++ b/nixos/modules/hardware/sensor/iio.nix
@@ -12,7 +12,8 @@ with lib;
           Enable this option to support IIO sensors.
 
           IIO sensors are used for orientation and ambient light
-          sensors on some mobile devices.'';
+          sensors on some mobile devices.
+        '';
         type = types.bool;
         default = false;
       };
